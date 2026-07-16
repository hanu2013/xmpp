%% Created automatically by XML generator (fxml_gen.erl)
%% Source: xmpp_codec.spec

-module(xep_ringme).

-compile(export_all).

do_decode(<<"contentType">>,
          <<"urn:xmpp:ringme:contentType">>, El, Opts) ->
    decode_ringme_content_type(<<"urn:xmpp:ringme:contentType">>,
                               Opts,
                               El);
do_decode(<<"no-notify">>, <<"urn:xmpp:ringme:hints">>,
          El, Opts) ->
    decode_hint_no_notify(<<"urn:xmpp:ringme:hints">>,
                          Opts,
                          El);
do_decode(<<"should-notify">>,
          <<"urn:xmpp:ringme:hints">>, El, Opts) ->
    decode_hint_should_notify(<<"urn:xmpp:ringme:hints">>,
                              Opts,
                              El);
do_decode(<<"no-route">>, <<"urn:xmpp:ringme:hints">>,
          El, Opts) ->
    decode_hint_no_route(<<"urn:xmpp:ringme:hints">>,
                         Opts,
                         El);
do_decode(Name, <<>>, _, _) ->
    erlang:error({xmpp_codec, {missing_tag_xmlns, Name}});
do_decode(Name, XMLNS, _, _) ->
    erlang:error({xmpp_codec, {unknown_tag, Name, XMLNS}}).

tags() ->
    [{<<"contentType">>, <<"urn:xmpp:ringme:contentType">>},
     {<<"no-notify">>, <<"urn:xmpp:ringme:hints">>},
     {<<"should-notify">>, <<"urn:xmpp:ringme:hints">>},
     {<<"no-route">>, <<"urn:xmpp:ringme:hints">>}].

do_encode({ringme_hint, 'no-route'} = No_route,
          TopXMLNS) ->
    encode_hint_no_route(No_route, TopXMLNS);
do_encode({ringme_hint, 'should-notify'} =
              Should_notify,
          TopXMLNS) ->
    encode_hint_should_notify(Should_notify, TopXMLNS);
do_encode({ringme_hint, 'no-notify'} = No_notify,
          TopXMLNS) ->
    encode_hint_no_notify(No_notify, TopXMLNS);
do_encode({contentType, _} = Contenttype, TopXMLNS) ->
    encode_ringme_content_type(Contenttype, TopXMLNS).

do_get_name({contentType, _}) -> <<"contentType">>;
do_get_name({ringme_hint, 'no-notify'}) ->
    <<"no-notify">>;
do_get_name({ringme_hint, 'no-route'}) ->
    <<"no-route">>;
do_get_name({ringme_hint, 'should-notify'}) ->
    <<"should-notify">>.

do_get_ns({contentType, _}) ->
    <<"urn:xmpp:ringme:contentType">>;
do_get_ns({ringme_hint, 'no-notify'}) ->
    <<"urn:xmpp:ringme:hints">>;
do_get_ns({ringme_hint, 'no-route'}) ->
    <<"urn:xmpp:ringme:hints">>;
do_get_ns({ringme_hint, 'should-notify'}) ->
    <<"urn:xmpp:ringme:hints">>.

pp(ringme_hint, 1) -> [type];
pp(contentType, 1) -> [name];
pp(_, _) -> no.

records() -> [{ringme_hint, 1}, {contentType, 1}].

decode_ringme_content_type(__TopXMLNS, __Opts,
                           {xmlel, <<"contentType">>, _attrs, _els}) ->
    Name = decode_ringme_content_type_attrs(__TopXMLNS,
                                            _attrs,
                                            undefined),
    {contentType, Name}.

decode_ringme_content_type_attrs(__TopXMLNS,
                                 [{<<"name">>, _val} | _attrs], _Name) ->
    decode_ringme_content_type_attrs(__TopXMLNS,
                                     _attrs,
                                     _val);
decode_ringme_content_type_attrs(__TopXMLNS,
                                 [_ | _attrs], Name) ->
    decode_ringme_content_type_attrs(__TopXMLNS,
                                     _attrs,
                                     Name);
decode_ringme_content_type_attrs(__TopXMLNS, [],
                                 Name) ->
    decode_ringme_content_type_attr_name(__TopXMLNS, Name).

encode_ringme_content_type({contentType, Name},
                           __TopXMLNS) ->
    __NewTopXMLNS =
        xmpp_codec:choose_top_xmlns(<<"urn:xmpp:ringme:contentType">>,
                                    [],
                                    __TopXMLNS),
    _els = [],
    _attrs = encode_ringme_content_type_attr_name(Name,
                                                  xmpp_codec:enc_xmlns_attrs(__NewTopXMLNS,
                                                                             __TopXMLNS)),
    {xmlel, <<"contentType">>, _attrs, _els}.

decode_ringme_content_type_attr_name(__TopXMLNS,
                                     undefined) ->
    erlang:error({xmpp_codec,
                  {missing_attr,
                   <<"name">>,
                   <<"contentType">>,
                   __TopXMLNS}});
decode_ringme_content_type_attr_name(__TopXMLNS,
                                     _val) ->
    _val.

encode_ringme_content_type_attr_name(_val, _acc) ->
    [{<<"name">>, _val} | _acc].

decode_hint_no_notify(__TopXMLNS, __Opts,
                      {xmlel, <<"no-notify">>, _attrs, _els}) ->
    {ringme_hint, 'no-notify'}.

encode_hint_no_notify({ringme_hint, 'no-notify'},
                      __TopXMLNS) ->
    __NewTopXMLNS =
        xmpp_codec:choose_top_xmlns(<<"urn:xmpp:ringme:hints">>,
                                    [],
                                    __TopXMLNS),
    _els = [],
    _attrs = xmpp_codec:enc_xmlns_attrs(__NewTopXMLNS,
                                        __TopXMLNS),
    {xmlel, <<"no-notify">>, _attrs, _els}.

decode_hint_should_notify(__TopXMLNS, __Opts,
                          {xmlel, <<"should-notify">>, _attrs, _els}) ->
    {ringme_hint, 'should-notify'}.

encode_hint_should_notify({ringme_hint,
                           'should-notify'},
                          __TopXMLNS) ->
    __NewTopXMLNS =
        xmpp_codec:choose_top_xmlns(<<"urn:xmpp:ringme:hints">>,
                                    [],
                                    __TopXMLNS),
    _els = [],
    _attrs = xmpp_codec:enc_xmlns_attrs(__NewTopXMLNS,
                                        __TopXMLNS),
    {xmlel, <<"should-notify">>, _attrs, _els}.

decode_hint_no_route(__TopXMLNS, __Opts,
                     {xmlel, <<"no-route">>, _attrs, _els}) ->
    {ringme_hint, 'no-route'}.

encode_hint_no_route({ringme_hint, 'no-route'},
                     __TopXMLNS) ->
    __NewTopXMLNS =
        xmpp_codec:choose_top_xmlns(<<"urn:xmpp:ringme:hints">>,
                                    [],
                                    __TopXMLNS),
    _els = [],
    _attrs = xmpp_codec:enc_xmlns_attrs(__NewTopXMLNS,
                                        __TopXMLNS),
    {xmlel, <<"no-route">>, _attrs, _els}.
