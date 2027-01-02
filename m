Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900420;
	b=qbPl07Zu/ENFPNzliuaNY6Db5B09OZkfgQgECaedf0xMkF2AA7pLfvFDYgi3R3Z/2iv8
	 7YIwvFedfg6R60EiC7auielSFgM5gM5fQdyN4pfriwmH0pDXvnBr9gAbI4AI61VNit2DP
	 dojIcRW/hsPpGkNLVXGtGaQLKZKoziClgwpzcc7tGzjQX2g2gU8nC7UOcvzt6p25u/8M1
	 /jRGohpOWNkiTuDO84R7wNmuhyHIMEo49+d1QmlGjzExAqqN0mYvDeFX+xbzgIDNylBRI
	 h3NdF9mnjpmLQ1Ha/6UgV7j0U9smmGUaYl6RAB6+3oMlyIRPFYjxQckpcLdT/39tIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900420;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JUcqmU6FlskmydD3BFW1vyeVx7N1AJTxT8eZ6sj//cc=;
	b=IAXVQDELaWR1A3++1p3zVrNlzGLjythQ950zSCrD7ilgD5t1cCrf0m0D/42SBrohZlZX
	 Za/xInVPcUqN3UXclF+qQg9+zgQTV9jQDQ20ah8urTSAkGWt5KnRiq4K6MZpD6jdvR2nJ
	 PJjb75QrO6INakjEir6wqUaWj8wohmN6CPTTbY/cad6eIokL8Vwa8qnC6tbYVrUzIvJ8D
	 o1W50Bm5Du5mOfjWPhlSuj18+B0sZezUctHc++2GH/aHgKtw68YNBG6un+s+2CG44wZ8U
	 yYU65XprR00nwqZZx7bAIRUKscIvx6DDs/iDMNVpxm0LrVu5PhKrknvGcwdSs4I7E8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=O9VguuQ0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZBZ0Z4Pu;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FFC606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 14:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=O9VguuQ0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZBZ0Z4Pu
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 9218C1300659
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 09:33:38 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Sat, 02 Jan 2027 09:33:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1798900417; x=1798904017; bh=JUcqmU6FlskmydD3BFW1vyeVx7N1AJTx
	T8eZ6sj//cc=; b=O9VguuQ0E0B0sJxxuPsLR8IDhv5ECFX04jRd7n81jn1m/NBz
	dIiBaPWFX71Sz1mKFZxX72wzc0qz7YfAtIh+GsdANGx2VTHucHLWvgXEtsGAjemh
	UGx8bsWDS77c6N3Us8dZbXww585obDjEH+aVz+0kxNwll4qaEjaO076OqLYOqjb8
	JwANQ+q2obk+e1bPrRu2xZdJy+UshNlG+Tv+yAtQsbq3+9JGkt1MGUXdaghTHDXf
	wInFV0ulpfcoCJIpkPOaVYAcmnQB65DWV3uFSS1EWd1NI8W1xP1reV9x2SRoT0ic
	lutnZxR5ZHgV3erKygyx/YDzF8CG+jcD0R5RJg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798900417; x=
	1798904017; bh=JUcqmU6FlskmydD3BFW1vyeVx7N1AJTxT8eZ6sj//cc=; b=Z
	BZ0Z4Pu/pjl+s+gwi/VmV5dbT0iHrcyhq8M+Cbm3m8tanNVHFUT1AuxfU1mRTaMX
	imPimwG5IF9f1m1uMyXE+bo2pqlKyDZhzxhQmhJ/J1P3UTG0/Nf1vBAKIAHXwe4L
	KhpDg9XWGh7epYVJE4t1sjxLoeluZVhIwHDm3obt2CDR0vM31P5IBPnwcsjHD4CW
	K2xPswhXtrAtQ7sFcI4d9aC1w3BpeiTIhsXYc64WX8dw1wjGVd1lpYIQwBx4cJxI
	q6pW6WqPWwzdMvY41kOsNmv32q2P+aDUYS3MDLSewmGwvR/X9xV9sRZaqxPio9K5
	iGOcp/7+ZMsTlIDS5SVFQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798900417; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:EXHcmqhzASj743rmrPqLLwkyK5LKT++KH33hMmvyUyIhakY
	MZVIZzmpAoDJadk8gBboiw3s2aOo0Fig/R04d7kqdrHn7Bmmhuy+2bWdhb3WuGju
	PLZo9TmL3FcZgUkrjI4Qt7UgHkUk6O3QFE01B5uyPAmESQDDPHp6IoPXzBykS44p
	5vG8rZHkSBHQKdwLPAgElwsxvhJL6APc6LwjCTt/PGa/WRHHNa7BhcZYgA73jXNn
	U5QpXzaTIdUJxGVEQMnVeOLXtRbE/s33r4jUl6jZmP90cDdeNL/LWlB6B9j0Ly+E
	N8mp72u3c5cFZU7EujT1L22nT7254/tbj+mVQdQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zwYHyKDx1WD4mO+LebjL9gZpzmLtBaUssx8SA2WijBM=:JUcqmU6FlskmydD3BFW1vyeVx7N1AJTxT8eZ6sj//cc=;
X-ME-Sender: <xms:wAo5a1rCPEY2PhuHIzj7tjykyLlFbV5tD-rAgYWEgKQRS646oZBaoQ>
    <xme:wAo5axq6XCqCf5x3wTZYh1dsrXAnHEIQn-sSVratOuzmqmoQWAzyiMnseopLXwMCD
    WZpUQwfVNpTVTofrPQdmW45IewgadIfEm8_p0zH49E-cnuCBr1DobQ>
X-ME-Received: <xmr:wAo5a40n5ZxB1gPtSyY18cRFhVLETXDEduEXIwuSVxMWxqcgqinKFHEni3vB6loJx5x4BLnKcoCozE6Lxg-ouMsnV45SRkBtEF90vGw>
X-ME-Proxy-Cause: dmFkZTGwiSm5SUsTfNryfO272D4ZbjjtaOgJJLDNyCIQJQTwYUAs6938hZ2SvQy6VB0dEz
    ctoVfVAU3b6Ak49pkUDyOd4GnAp/6he1lczqAe/1Xc2NigRQf1lm1jSAufa8Hxj2fwe4cq
    spK4233aMBut48hgqw3jLMVhDKHtaghwGXnvkTQ0ZaBYnS2jgMQdGwOxm6vyyrzACROG+u
    iP5SyVEhdxXjRZCXtoVYks07Dmx/CSM5d7MFYtuwr3mIBdcRVTKTOUjsHvoxmoQi8dFi7J
    TgA8QiYYnUN7KGMz/BsRRN+D8WASThde8asmPVy3Qya+kdBd31+OqfA8rpYn71pCD/oPAK
    SHsmLVb9YGhRRwID/i6r9fEp5d9ucd3NZgva5m746gTrzN6P5fBaXlOyR96qo5UTf6FT1e
    6aFVX31hMI2H/pWOcRH3UbGJcxgeBGr5LCKz0nzamMnb9TU3wxgCbp7jVDr6Ht8FnOOSg0
    8zIn0wOLTHRvgP4Js173gUPLFYZ1G7ftmfjsR09cZgQ4zO6XcqjXTOTUVRzJbfoStbxe4w
    A3+4seEDuOISbSzXYLZr09TueWgCW9o1sYljc611KXdjezlKuRYSVXT/Pylz1+CUMJVDJ1
    Uzw2grE6Chfg4iJhGWf+SjUfRVI6N1pN559Ycg11oMzB8HAowCvS8NIA9u8A
X-ME-Proxy: <xmx:wAo5a_GCzktEO2CS1MLhzlcERoNWP_t4gSBVXLjpC7fA2CFlLDY6EA>
    <xmx:wAo5azGXgQd28Pvk3eSMZwR8y7OnWbvL7y0CySO5fmBa2uMC1LE0gg>
    <xmx:wAo5ay5G47FlUWQ_Ng7t_u_KYqmE8mzAouHMmVV9kj2QjGoEZ1nNHQ>
    <xmx:wAo5a4wKWAyTCZObHL3lW0ni6NAWuhnL_N-59bwYR-Nkw-M_NbPV4A>
    <xmx:wQo5axiQku1_g8jLFJlNkJui0-zyeEaaI7bBJ1QS_YmswQtPIM374A1B>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 09:33:33 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Carson White <carsonwhite060@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: peda@lysator.liu.se,
	andy@kernel.org,
	dlechner@baylibre.com,
	liambeguin@gmail.com,
	linux-iio@vger.kernel.org,
	nuno.sa@analog.com
Subject: Re: [PATCH 1/2] iio: afe: rescale: Widen fixed-point operands before taking abs()
Date: Sat,  2 Jan 2027 22:33:13 +0800
Message-ID: <20270102143313.1451949-1-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAMrKeeGoQj=tCCOj+mVLnM1vZqk9=mox0NLk+0kH4740GMUTTg@mail.gmail.com>
References: <20261231031421.614-1-carsonwhite060@gmail.com> <20261231031421.614-2-carsonwhite060@gmail.com> <20261231122833.4803e4b2@jic23-hlaptop> <CAMrKeeGoQj=tCCOj+mVLnM1vZqk9=mox0NLk+0kH4740GMUTTg@mail.gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 31 Dec 2026, Carson White wrote:
> I haven't found one, and I have no hardware report. I don't think
> this needs the fast path or a stable backport.

Confirmed on iio/testing (a999f037d999) as well: rescale_process_scale()
is only called from rescale_read_raw(), the largest reduced coefficient
across the 83 in-tree rescale DT nodes is 2047/47
(k3-am62p-verdin-zinnia.dtsi), and the most negative literal
INT_PLUS_{MICRO,NANO} scale in drivers/iio/ is -470 (adis16201.c).
Dropping Fixes: for the normal cycle makes sense.

Tested the series with KUnit on both x86_64 UML (iio/testing
a999f037d999) and arm64 hardware (Orange Pi 5 Plus, RK3588,
next-20261127). On both architectures, stock passes 58/58 tests, patch
2/2 alone fails iio_rescale_test_min_scale (58/59), and patches
1/2 + 2/2 pass 59/59 with W=1 -Werror clean builds.

Tested-by: Yu-Ti Kuo <yuti@eastwillow.dev>

[AI tools assisted with the in-tree reachability scan and KUnit setup.]
