%% @author Administrator
%% @doc @todo Add description to web_service.


-module(web_service).

-include("common.hrl").
-include("record.hrl").

-define(LOOP, {loop, {?MODULE, loop}}).   %% 调用
-define(NAME, {name, ?MODULE}). %% 进程名
%% ====================================================================
%% API functions
%% ====================================================================
-export([start_link/1, stop/0, loop/1]).


%% ====================================================================
%% Internal functions
%% ====================================================================

%% 开启web服务
start_link(Options) ->
	NewOpts = [?LOOP, ?NAME | Options],
	%%io:format("~n====Module:~p====start_link==NewOpts:~p=====~n", [?MODULE, NewOpts]),
	mochiweb_http:start_link(NewOpts).

%% 停止服务
stop() ->
	mochiweb_http:stop(?MODULE).

%% 处理请求
loop(Req) ->
	"/" ++ Path = Req:get(path),
	ClientIP = Req:get(peer),
	%%io:format("~n====Module:~p====loop=ClientIP:~ts=====~n", [?MODULE, ClientIP]),	
	%%io:format("~n====Module:~p===http=method:~p=====~n", [?MODULE, Req:get(method)]),
	try
		case http_util2:check_ip(ClientIP, game_web) of  %% 检查ip
			true ->
				case Req:get(method) of
					Method when Method =:= 'GET'; Method =:= 'HEAD' ->
						http_handler:handle_get(Path, Req);
					'POST' ->
						http_handler:handle_post(Path, Req);
					_ ->
						Req:respond({200, [{"Content-Type", "application/json"}], ""})
				end;
			_Error ->
				%%io:format("~n====Module:~p====check_ip=_Error:~ts=====~n", [?MODULE, _Error]),
				Report1 = [{id, ClientIP}],
				?ERROR_MSG("web request illegal ip  ~w", [Report1]),
				Req:respond({200, [{"Content-Type", "application/json"}], ""})
		end
	catch
		Type:What ->
			Report =
				[
				 {path, Path},
				 {type, Type}, {what, What},
				 {trace, erlang:get_stacktrace()}
				],
			?ERROR_MSG(" web request is failed  ~w", [Report]),
			%% NOTE: mustache templates need \ because they are not awesome.
			Req:respond({200, [{"Content-Type", "application/json"}], ""})
	end.





