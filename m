Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612402;
	b=KcbCb5BUQvVUICwI4syotvAnzq4u+5PXBCRsrxNFFWX2/1DAbltpzBZp5j3xHsVqQ32b
	 hXi+8UCtwkUsXS7cFozZjHKCdVh2mL3EMqIStaQBQMeoHRUyJLpeBFLFVumZaK5/nK3T4
	 beFerdJ6gNjk4WIDUfvr3LS28CKGvpJW21V/GRcBx2aM+Cytr1EHYbUQhFEY1qA5zjczt
	 zmTmohshgjxBWBt+RZOG3zb4k9VN9Ct1z3dYU8tveTakp17eaKrW2Mxj7/p22Iaa+wQv2
	 YlcFmBwHaWufOxGACMbFfUjiy45cZtWcyyj3q5HtY2x4ez7zLJ604taIsPMmcXJEViw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612402;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=y6pLlHp2qLEp+7qGy0lJHQADSIDi7s780spTUdPG+dg=;
	b=TihNhGJy979w0JobSiX7gX5EbqoUyvspYgte9GVx/EPn+Sq5i+/JXysBSgo2LU4M1dAD
	 dhEcjszUmstz9oCEez5K0KZ7MDBabaU+wQ+PorvOlYlMhAWo5ZxxTgPMvT+CmkodpldrZ
	 iIV9RyR/ltpql0DF1kMyboYoylXc8KwyO5hy32Wfc4gIBQjPcbL6QuvM2xdPd70kvK6Kl
	 w7Vjvatz07+BTOM2mMLCqEfLL1WlQWoMtePeizRtiJkFPUww778YyZCPiJ+z29gesQ5pw
	 8ZCrn846MOzQ32tpskF2l/zEPihWeLkX1Lz7kL4MNTXqKSi4ow1oDzTw/xb5161aOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=BCrdHOqX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l9wXGi95;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833FC606A68C
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 16:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833FC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=BCrdHOqX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l9wXGi95
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id AC4FC1380881
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 11:46:36 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 11:46:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797612389;
	 x=1797615989; bh=y6pLlHp2qLEp+7qGy0lJHQADSIDi7s780spTUdPG+dg=; b=
	BCrdHOqX9TinwaIn+HNJGwHXOb8RikFtAKH4sc1i32nEaG5IvBjnrGTvt3faiVAy
	Z0sz40ZRbxwFucJssCU2yFZG9keG/QXcFR+mciuaeaDSLIWWqAGzTM4QgFSJw6Wn
	OTmIbi4S8TMgjZol5XAbx1Mmkd357fySoM0YsXPG06y19L2ZJGnR4hVwTpTOrrgN
	muMDn97WB5tX9ChxCu/UiCpmwSNwnVNADAXWpFpUo2YMg03PdfQOqJ/6Yba+NpKM
	RZAy0ZwWFIASBVQcJ/XT90m3kwjcxx0w4/j0XvY9Ls881ICDnWoRZOQ5VxrlJRMp
	IixkOwWqdC1PZRXwmCF0Iw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797612389; x=
	1797615989; bh=y6pLlHp2qLEp+7qGy0lJHQADSIDi7s780spTUdPG+dg=; b=l
	9wXGi95+0rjuIPBvr2iye/8Sj8C/5jIGywwfg0S+QRm4H2myJbSgJACdoE7xSBm+
	lf317Odi8kG7ee0MBOrzGgH7y4vVzZDmFCTEqs9es8l0HDAePURxFuLQIcc+vAS5
	YKJ5MaecmaX/rNkIHnDACiB0gShjz5rSY+6OxufUBOOJElyJ1x0BV5PopCR6iFVX
	OKpnr2ctz4YmRMbdoXWO/00XWotpQRpknG0GyGU84JWwsriG5yZLeDdRfoZtJW4Z
	fo53BJnOIYWMZSoNnF2Bfm6DH3m4YUyZFI4bugrAWKh85BmA2zlzTQ9lSKa/sLEE
	K4+uhZxhbHpkaIkRaMAgA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797612389; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:mTFXBD6Dk/8yHzfrQKfT1Kyb/DeOzv44tkYTvNK6fT9+c7c
	Onhoh0577Z/YGi0ndO1mvP6yNEL71N5qcaZHbiy8m4rTS60k0R3wtil1xb3kBI6+
	lpzPsnSjeV+py53FxdcnDRQHPgT9u01CILE0diYR+IAta6iG6KzRykURZfhM6Skt
	+yUb9szZByNNtIuj5SranLcbLwydzzfEKb0lYEtADBlJoelbe4hgKv2uS9GWPUl2
	1E+Zr/miNhqJcCVemg0sFOxH+XnFBvDk7rXPpbFYCtmkDmDvzqDXsfI4R8IdKsG2
	B9IMlNJ04hjag/VL1DePbS4mp5dpUvM00rhigPQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:KGLxpF7Q6zeRlXxPNsYl4CJe5WBQLOmV9z4yfiMRx3A=:/fPrEGN5MnjgYLz7lfHMf3aSuzIhfF9hBbuj3r76/l0=;
X-ME-Sender: <xms:YGMla85pacgN1fJ7_ffs2s-uNMzJCRJ346A3Vq6Iu28gpteA3hdH6g>
    <xme:YGMla4v0ZxOaU_Y6ynIa0_KKRW1xWTWMSabT6qKizUQPPggWwUJ_M2-pC45VOAueL
    o3r3JQskJePHDXkpGiuyDrDF2SuCOB2vRDxs9nqmUhU_Mc2ipeOlpI>
X-ME-Proxy-Cause: dmFkZTEzSWoU5f6v7xYcsvh1DecTo9877ipbdM15rTY6AR4iz9DPatxCIZTSyVcSEbQd06
    2ZHbup139uh+se6fPuzsLfZcQ7a1lriJpAmCVcNBMaJuh7rw6c1pgJlw9YVL6y1KtrWvrV
    ifgpnYEaZq1RqPH2yJ6tSw+E6XwUaFP45EPuvU1z/jdkdZyQ7CWEBzg24G0BbQbGh6pn8O
    xS6D1igkZUqDTHMZ2mq8ITY8cLQd3uIbE6RC7zOH8uUBrwBPwjD9tRHcoRUndJK5G2GvTR
    rAFfpH+L+lEnTkZydoHuSxA2w2CNrJQVjwDV4vHpl+WGtu7cXo9zwf7eUVVpP0Ey68q3eT
    HZKGooJp6hcbVCLuGDJZob7ahM9b62dfs4P3hjU54wLrMZAdVE3GW8C0k2/B74pGQlHU3w
    yjGaXVIR+aKhkNfJJeCqLfugFk7987H/OzgsvmPeagOIlDXiiV90Wx3YOz6Dwqe5OC0crn
    WQE0S4Pzm4VqBsaJRZClcoi/xgLgKNpwzub/trBscsaSeEVj9cWkFv3rrQ7evHaSafVwRg
    PGKGPO4ADgX5AQzUZ5Qh7QnXMn+cD5QA9t9HbFZ8Js2nLrT0o7pk/hyANLAja4+oBSsJD6
    rhJvnfaBfvwjqjSfPOlgWPCv8fDJcx1oyF6koEdJlRvXpoSK9n6ZrLeO/3fA
X-ME-Proxy: <xmx:Y2Mla9ddG1y3gm6FAMK0u_Vl9xO2YWQAq6yCHOf8je9miqyvHnz1XQ>
    <xmx:Y2Mlaz-6Ul9geNi8e1iYOzdmf9odqu2mwxOKDCgQxNXXXKko3BfEGw>
    <xmx:Y2Mla1MGQYiF9a4AK1GJ_Fli7s0kD8AJ0qULYq8FVvGserIvTfU1PQ>
    <xmx:Y2Mla5Xa_J8_wT-EqBBRhP3jaZ8Bkdi-NEeRAUeXGqhzTJREAO_AlQ>
    <xmx:ZWMlazKA-6a6SlMxSQBkkE-Vk1DaWNCX6pS046PhpYGa0WIIUbTRuBfm>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id BCC5CF8009C; Fri, 18 Dec 2026 11:46:24 -0500 (EST)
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
X-ThreadId: AJeCWDvzd4uN
Date: Fri, 18 Dec 2026 17:46:04 +0100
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
Message-Id: <096b5dd6-df59-4467-b902-816e50e05a3b@app.fastmail.com>
In-Reply-To: <20261216143034.135345-2-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261216143034.135345-2-ramesh.shanmugasundaram.vt@renesas.com>
Subject: Re: [PATCH 1/4] dt-bindings: timer: renesas,rz-mtu3: Document RZ/G3L SoC
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 15:30, Ramesh Shanmugasundaram wrote:
> Document the MTU3a block found on the Renesas RZ/G3L SoC. It has the
> same channels, registers and interrupt sources as RZ/G2L, so the fallback
> compatible "renesas,rz-mtu3" is used and no driver changes are needed.
>
> Unlike on RZ/G2L, the ICU selects whether each MTU3a interrupt
> reaches its GIC SPI, outside this block. 29 of the 43 SPIs are
> shared with GPT.
>
> Like on RZ/G2L, the MTU3a block has a reset line, so make the resets
> property required.
>
> Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
