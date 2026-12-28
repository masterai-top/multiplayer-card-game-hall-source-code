%% @author Administrator
%% @doc @todo Add description to http_handler.


-module(http_handler).

-include("common.hrl").
-include("data_coin_merchant_record.hrl").
-include("data_large_recharge_record.hrl").

-define(LARGE_RECHARGE_PARAM, ["appId", "timespan", "sign"]).
-define(LARGE_PAY_ORDER_PARAM, ["appId", "packageId", "timespan", "sign", "gameUid", "sdkUid", "sfz", "uname", "uname"]).


%% ====================================================================
%% API functions
%% ====================================================================
-export([handle_get/2, handle_post/2, test/0]).


%% ====================================================================
%% Internal functions
%% ====================================================================

%% =========================处理get请求==========================

handle_get(_Path, Req) ->
	Report = [{method, Req:get(method)}, {path, _Path}],
	?ERROR_MSG("web method is error  ~w", [Report]),
	respond(Req, 200, "").


%% =========================处理post请求==========================
%% 充值信息
handle_post("recharge", Req) ->
	RequestData = parse_post(Req),
	%%io:format("~n==handle_post==recharge===RequestData:~p=~n", [RequestData]),
	case check_data(?LARGE_RECHARGE_PARAM, RequestData) of
		true ->
			case check_sign(RequestData) of
				true ->
					F = fun(ID, Acc) ->
								case data_large_recharge:get(ID) of
									#large_recharge_config{id = ID, hot = IsHot, need_rmb = PayMoney, name = Desc} ->
										Item = [{"packageId", ID}, {"isHot", IsHot}, {"payMoney", PayMoney}, {"desc", util:ascii_to_utf8(Desc)}],
										[Item | Acc];
									_ ->
										Acc
								end
						end,
					PackageList = lists:foldl(F, [], data_large_recharge:get_ids()),
					Json = http_util2:convert_json(PackageList);
				_Error -> 
					Report = [{data, RequestData}, {path, _Error}],
					?ERROR_MSG("recharge check_sign error  ~w", [Report]),
					%%io:format("~n==handle_post==recharge==check_sign==_Error:~p==~n", [_Error]),
					Json = ""
			end;
		_Error -> 
			Report = [{data, RequestData}, {path, _Error}],
			?ERROR_MSG("recharge check_data error  ~w", [Report]),
			%%io:format("~n==handle_post==recharge==check_data==_Error:~p==~n", [_Error]),
			Json = ""
	end,
	respond(Req, 200, Json);

%% 下单
handle_post("order", Req) ->
	RequestData = parse_post(Req),
	%%io:format("~n==handle_post==order===RequestData:~p=~n", [RequestData]),
	case check_data(?LARGE_PAY_ORDER_PARAM, RequestData) of
		true ->
			case check_sign(RequestData) of
				true ->
					{_, GameUID1} = lists:keyfind("gameUid", 1, RequestData),
					GameUID = list_to_integer(GameUID1),
					lib_web_service:update_player_coin_merchant(GameUID),					
					{_, SdkUid} = lists:keyfind("sdkUid", 1, RequestData),
					{_, Money} = lists:keyfind("money", 1, RequestData),
					ServerId = lib_player:get_player_server_num(GameUID),
					{_, ProductId1} = lists:keyfind("packageId", 1, RequestData),
					ProductId = list_to_integer(ProductId1),
					Subject = get_large_recharge_info(ProductId, name),
					ExtraInfo = get_order_extrainfo(GameUID, ProductId, ServerId),
					BillNo = get_order_no(GameUID),
					OrderInfo = [{"sdkUid", SdkUid}, {"money", Money}, {"serverId", erlang:integer_to_list(ServerId)}, 
								 {"productId", ProductId1}, {"subject", Subject}, {"extraInfo", ExtraInfo}, {"billNo", BillNo}];					
				_Error -> 
					Report = [{data, RequestData}, {path, _Error}],
					?ERROR_MSG("order check_sign error  ~w", [Report]),
					%%io:format("~n==handle_post==order==check_sign==_Error:~p==~n", [_Error]),
					OrderInfo = [{"sdkUid", <<"">>}, {"money", <<"">>}, {"serverId", <<"">>}, {"productId", <<"">>}, 
								 {"subject", <<"">>}, {"extraInfo", <<"">>}, {"billNo", <<"">>}]
			end;
		_Error ->
			Report = [{data, RequestData}, {path, _Error}],
			?ERROR_MSG("order check_data error  ~w", [Report]),
			%%io:format("~n==handle_post==order==check_data==_Error:~p==~n", [_Error]),
			OrderInfo = [{"sdkUid", <<"">>}, {"money", <<"">>}, {"serverId", <<"">>}, {"productId", <<"">>}, 
						 {"subject", <<"">>}, {"extraInfo", <<"">>}, {"billNo", <<"">>}]
	end,
	Json = http_util2:convert_json(OrderInfo),
	respond(Req, 200, Json);

handle_post(_Path, Req) ->
	%%io:format("~n==handle_post======_Path:~p==~n",[_Path]),
	?ERROR_MSG("unknown path ~w", [[{path, _Path}]]),
	respond(Req, 200, "").

%% 返回数据
respond(Req, Code, Data) ->
	Req:respond({Code, [{"Content-Type", "application/json"}], Data}).

%% =================================================
%% 解析数据
parse_post(Req) ->
	%%io:format("~nReq:recv_body():~p~n", [Req:recv_body()]),
	try
		case mochijson:decode(Req:recv_body()) of
			{struct, DataList} ->
				DataList;
			_Error ->
				%%io:format("~n===parse_post==_Error==:~p~n", [_Error]),
				?ERROR_MSG("mochijson decode  error ~w", [[{error, _Error}]]),
				[]
		end
	catch
		_Type:_What ->
			%%io:format("~n===parse_post==_Type:~p, _What:~p~n", [_Type, _What]),
			?ERROR_MSG("parse_post error ~w", [[{_Type, _What}]]),
			[]
	end.

%% 验证数据
check_data([], _JsonData) ->
	false;
check_data(VerifyParam, JsonData) ->
	case check_param_full(VerifyParam, JsonData) of
		true -> true;
		_ -> false
	end.

%% 检查参数是否齐全
check_param_full(VerifyParam, JsonData) ->
	F = fun(Key) ->
				case lists:keyfind(Key, 1, JsonData) of
					{_Key, Val} when length(Val) > 0 -> 
						IsTrue = check_param(Key, JsonData),
						if
							IsTrue =:= false ->
								?ERROR_MSG("check_param error  ~w", [[{_Key, Val}]]);
							true -> skip
						end,
						%%io:format("~n===check_param==Key:~p===IsTrue:~p=~n", [Key, IsTrue]),
						IsTrue;
					_Error ->
						?ERROR_MSG("can not find key:  ~w", [[{Key, _Error}]]),
						%%io:format("~n===check_param==Key:~p===_Error:~p=~n", [Key, _Error]),
						false
				end
		end,
	lists:all(F, VerifyParam).

%% 验证appid是否正确
check_param("appId", JsonData) ->
	case lists:keyfind("appId", 1, JsonData) of
		{_, AppID} -> 
			case data_config:get_large_recharge_key(AppID) of
				undefined -> 
					?ERROR_MSG("check_param appId:  ~w", [[{appid, AppID}]]),
					false;
				_ -> true
			end;
		_ -> false
	end;
%% 	true;

%% 验证sign值
check_param("sign", _JsonData) ->
	true;

%% 验证请求的时效性
check_param("timespan", JsonData) ->
	case lists:keyfind("timespan", 1, JsonData) of
		{_, TimeSpan} ->
			NowTime = util:longunixtime(),
			(NowTime - list_to_integer(TimeSpan)) =< 5 * 60 * 1000 * 1000;
			%%true;
		_ -> false
	end;

%% 验证礼包信息
check_param("packageId", JsonData) ->
	IdInfo = lists:keyfind("packageId", 1, JsonData),
	MoneyInfo = lists:keyfind("money", 1, JsonData),
	case {IdInfo, MoneyInfo} of
		{{_, RechargeID}, {_, Money}} ->
			NewRechargeID = list_to_integer(RechargeID),
			NewMoney = list_to_integer(Money),
			case get_large_recharge_info(NewRechargeID, need_rmb) of
				NeedRmb when is_integer(NeedRmb) ->
					NewMoney =:= NeedRmb;
				_ ->
					false
			end;
		_ -> false
	end;
%% 	true;

%% 验证金额
check_param("money", _JsonData) ->
	true;

%% 验证玩家信息
check_param("gameUid", JsonData) ->
	lib_web_service:check_player_coin_merchant(JsonData);

%% 验证玩家平台账号
check_param("sdkUid", _JsonData) ->
	true;

%% 验证银商身份证
check_param("sfz", _JsonData) ->
	true;

%% 验证银商姓名
check_param("uname", _JsonData) ->
	true;

check_param(_, _) ->
	false.

%% 验签
check_sign(JsonData) ->
	{_, Sign} = lists:keyfind("sign", 1, JsonData),
	%%io:format("~n==check_sign===Sign:~p===~n", [Sign]),
	{_, AppID} = lists:keyfind("appId", 1, JsonData),
	AppKey = get_app_key(AppID),
	%%io:format("~n==check_sign===AppKey:~p===~n", [AppKey]),
	NewJsonData1 = lists:keysort(1, JsonData),
	case lists:keyfind("uname", 1, NewJsonData1) of
		{_, Uname} ->
			NewName = util:ascii_to_utf8(Uname),
			NewJsonData = lists:keyreplace("uname", 1, NewJsonData1, {"uname", NewName});
		_ ->
			NewJsonData = NewJsonData1
	end,
	%%io:format("~n==check_sign===JsonData:~p===~n", [JsonData]),
	%%io:format("~n==check_sign===NewJsonData:~p===~n", [NewJsonData]),
	SignData = lists:concat([Val || {Key, Val} <- NewJsonData, Key =/= "sign"] ++ [AppKey]),
	SignFlag = string:to_lower(util:md5(SignData)),
	%%io:format("~n==check_sign===SignFlag:~p===~n", [SignFlag]),
	%%io:format("~n==check_sign===SignData:~p===~n", [SignData]),
	if
		Sign =:= SignFlag -> true;
		true ->
			?ERROR_MSG("check_sign error:  ~w", [[{appid, AppID}, {appkey, AppKey}, {Sign, SignFlag}]]),
			false
	end.
%% 	true.

%% 获取key
get_app_key(AppID) ->
	data_config:get_large_recharge_key(AppID).

%% 获取订单额外信息
get_order_extrainfo(UID, ReahargeID, ServerID) ->
	lists:concat([player_id, "=", UID, ",", 
				  rechargeId, "=", ReahargeID, ",",
				  server_id, "=", ServerID]).

%% 获取订单id
get_order_no(UID) ->
	UIDCode = lib_player:player_id_to_special_id(UID),
	lists:concat([UIDCode, util:longunixtime()]).

%% 获取充值礼包的信息
get_large_recharge_info(ID, Field) ->
	case data_large_recharge:get(ID) of
		#large_recharge_config{} = Info ->
			case Field of
				name -> util:ascii_to_utf8(Info#large_recharge_config.name);
				need_rmb -> Info#large_recharge_config.need_rmb;
				_ -> Info
			end;
		_ ->
			undefined
	end.

%% parse_qs(Req) ->
%% 	case Req:get(method) of
%% 		'GET' ->
%% 			RawPath = Req:get(raw_path),
%% 			{_, QueryString, _} = mochiweb_util:urlsplit_path(RawPath),
%% 			QueryString;
%% 		'POST' ->
%% 			%% I don't handle recv_body return undefined, it's a error return no_body_data
%% 			mochijson:decode(Req:recv_body())
%% 	end.

test() ->
	List = [[{"aa", 123}, {"bb", 456}],
			[{"aa", 123}, {"bb", 456}]],
	L2 = [{"aa", 123}, {"bb", 456}],
	J1 = http_util2:convert_json(List),
	J2 = http_util2:convert_json(L2),
	{J1, J2}.






