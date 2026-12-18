Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610563;
	b=gZf7J9SJR0fFptq+hvEXyTohUYtJRuttpg89WukJInMX/Bauto3SYCTbM7IVqE1iQJw/
	 n8sETtS+pA/acUT1O0AfHw5xm3tRngfekHiqc27oAgYmY0khBjxEL9Hbz4aswSQS7U2e/
	 E6TCxm7mdPmhBpufQfcCkovru14LBfUa2zK/bs8adk19wZZd+V2xWDe5p6zdrhSYIDeGX
	 t2gFI1r6hpdnRWL45QeiosBXlhS1IU24U5WW44/DKme/z97xU8Res9xkhbcXSyK4EvZBR
	 nqtpy7PVsaqEeyIZwFkNfwkv0ZxpHSzJXfJ97sKdHKv6l9AGfWNPf5c3nSee3JTJNgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610563;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=J2uCQyhsT37I1J1cWRx0gnfX3uNd0pJbdUqNEqsSIkY=;
	b=SWujdfaolMq2pJu0yvt6H7lX+EzIgzFCBHDr7rkefymZaRMhR3kxS2OSxSxVscUzKsle
	 AJG6NOB27yZSkUt9ZI1OtSsUgUnyO6J6gZRmF3W3Gu4VVXMJCzAEkosaD5zsfTomLm+9y
	 kXVdrgkJAK/YwFgAPcAtGnCmfCy8U2qGJGG9/oKPestbkBaWqHdvgIxReJYeUa1rSd0Wd
	 Y8bc4J20Jv7We5l6FkS9YVY7Fq8pyTsHRYLu4aKwA6d/osUeWW8dMdjK4o8z1Q0dvaFhz
	 dbmo6/5Z4qGcmTVqtMeUUCmo2s63eBd+Q90+7kOIYxZS87nHUz8KfLPb2/TY+J42NtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=elP5F6w0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CGphCNYe;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FA3606A32F
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 16:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40FA3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=elP5F6w0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CGphCNYe
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 391391380871
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 11:16:02 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 11:16:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797610554;
	 x=1797614154; bh=J2uCQyhsT37I1J1cWRx0gnfX3uNd0pJbdUqNEqsSIkY=; b=
	elP5F6w0ktFF6zUNPSImPRZaqgK6STxDQPy/Rqd16iRk3ZiCh+v0TUyaJ72kqROy
	JKBcbZCplY3ZaHPJdYUxzpzM5oWRoYN3fI/IGKm4OafKpu8HrqOVkGxSIaNOiVsj
	hzj+YD01BDzV2q/S8dRxC9rkSUW8sb2QaLJu44B0jQNtO19r5NhMhy9BL5rgMr6r
	xHOk3OVWb5V+d8dCdMgE4E8eY1+gRfTKGtuodzJiWdGXFwyIUy+fi9S2pv2mUijy
	pNRwBT0JhXjVP8vKJ9Hy6H4Mp3oIdbF5G4omyKuXlFz/ug3MTA2aCNgY6alw1FVo
	VFPCovxCJHrWW1KHDHtebw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797610554; x=
	1797614154; bh=J2uCQyhsT37I1J1cWRx0gnfX3uNd0pJbdUqNEqsSIkY=; b=C
	GphCNYeFaa53g5z8V78Cz8UW0tZAJMqq+fUXzHvWIOtgOWrX52MuCw/n0aJQlik0
	EmKvbGSWTCfjguFx1mKx9124ng7qtQElEqU5gcJJF5r89RNeJJZnNExTav14EUvP
	4JYduBlV2YqTC2xsmngFQHsNHWy4Bk88XLHb3VA8gZfj36uyzEnebkOxqD8g+Qbs
	Y3N5S0ayh4kpBzuollrDW4w0sPoV6qef/tav0ePrVnTqZAJN+jNLnB66SP3urXvf
	OqEt6taAluf/o7j9DRbXuftIxaAhysR81yBwjMUapiybpOCZ5/vZvrRTMwHMc8re
	omH9f5amUNc4hrJT8NdfA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797610554; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:B3Wvjd5Ab/F9jFxPtbrtCGu7s62Q54OXTyRvR11zTYR0Vq7
	hR7KsazgKD3lKYC2UEoRQ9v6Qg1+R1Q+BW62Tnk1Bpl0CI/DBJCG1jM2EZnOR0o+
	t/o8I0NBb9O2uAD34GiYi1T9oEwdEnzShvedc7VWJarNdk6u8UBsHusDs+XC/Fe4
	WOsU15MUK5rn9lEW6Um3jUVn9TQ31KJc0+wBLrA8C6+flrFdrXaHQf3DfLRACf0+
	aB0rgnQy8oYGm9ZtrIhuytAFR95LVEZVJF3PUeaVJOKvz+RoJgUnzZBCnCW1loLv
	TgCnBE9EgzFe7P/YrFd4DUz5upY9Blok1Zo2ihg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fY0gdlBeD5cvCNUweTJGfb/bCTorF3buYug0iGZL8ig=:dfLpC2anGQESf3ogWrcT2tx9Qlh9KQMPbJeecT+11CQ=;
X-ME-Sender: <xms:Nlwla_euJ3csscGuhSprRleD1Y8MP6PzPyL5kDuRHpUTpqf-629q-w>
    <xme:NlwlawA9WryawDNkNfRO97KSYTa2mbb4Qxhzt5f8qV5cmLnc7-_Ohfu8w_UKDRPKc
    t6Ypxk5Q8h1Lm29EpGmS1DQp9s9vUrfVnn7oL3SN2fg5xszsYeJSCI>
X-ME-Proxy-Cause: dmFkZTFMnJlJKxJEz1WCms8rrXQ14YUR9BqmXjhabAcMyOu6UKHgaJTRKBun5wL4SxvQEG
    uN6ntxevfW8I+MIpJHu4Y9yH6xPUm5KHEkBLNldxRR2fSETMMhh1a+lH221uYkmsA0e8Lt
    OFStpP0FbfY1WpHKyls/+8yZGVW8fEFnCyBWa+rhAwggHcdN3x1JV9krganDHNQnPzsi3r
    YgotMtgdGYRKVDSe2iEhO/CBWz5KrFN2/0KFATC3BbdVoc1t6JggP9rCGiocbHgc/MnPP4
    kv10AiTjJXJY+pg164q6bEiID+G9AZufbqF5q91n6rz2V4/D96FbYxiNK7UhTLd1WTwgg0
    PLU/y75NxPQXpaBRppScBGek5KeQUpZnGbCgArpocFaHcfnY+froC42cOd4m6lGOAJZLhN
    tZDKAkwko7rKc8Hu1UsJrYRIIn+Sm2rpZE9MUPzspMZnpqlM7P9M1c3+gmFkBgRcl1ulaa
    qVFlpbD08vkseq0C2VSeSAxbWPu16zYhEf0ZbJzaOb3OMTyOl/qJH1MTjXi6UaLc4K8yFp
    dZUrleiTEx9DuuwpZCzblJ8Kf5TYiz/N+vGTDQsr/vKeqoFZTZrL41cCT8URnh07chnXhd
    ZeTsWEQAp3om0G43S0CN40Y7qcmTxiATu3fbqoDoUYTyGkSUXaBVBGGrfwqA
X-ME-Proxy: <xmx:OFwla1Ded5Zcm-rjcRY-qOowE_LaVt1nloV2KlKiiRIfk3LHS0KTaA>
    <xmx:OFwla8QjrrFB2NvezkH4sumh3ao7vtrLakCQi_qSLHaCRZ4nM3hIVw>
    <xmx:OFwla_RxllZBJApFgE0WNS-X4RQvyK_vqev_ZrJiTefaDUDIvac7zQ>
    <xmx:OFwlayJUeg-1yl6hNkCyQJjEGEX0IoFJke2qS5VWIYbnGbe14jG0Fg>
    <xmx:Olwla9eFt__oWH_AXdRgW1lqQ7YAqj_jbFYfq8rjqF4uH_J0Hi6X8-UM>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6710EF8009C; Fri, 18 Dec 2026 11:15:50 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Abk0MXEyynC-
Date: Fri, 18 Dec 2026 17:15:30 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Ramesh Shanmugasundaram" <ramesh.shanmugasundaram.vt@renesas.com>
Cc: "Cosmin Tanislav" <cosmin-gabriel.tanislav.xa@renesas.com>,
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Daniel Lezcano" <daniel.lezcano@kernel.org>, tglx@kernel.org,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>
Message-Id: <73297a4c-1c6d-4dec-a776-4cee6b6a0ae2@app.fastmail.com>
In-Reply-To: <20261216143034.135345-3-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261216143034.135345-3-ramesh.shanmugasundaram.vt@renesas.com>
Subject: Re: [PATCH 2/4] clk: renesas: r9a08g046: Add MTU3a clock and reset
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 15:30, Ramesh Shanmugasundaram wrote:
> Add the MTU3a module clock and reset entries.
>
> Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-clk for v7.6.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
