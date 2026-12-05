Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486342;
	b=QenxdfTu4QYvlTDRJk5AC8iVPY0WUJc2Wk1k0MJcDfoTTXrZMDR4yIzN9QSdEo5oh9V8
	 3ZAkMsxBAcDyQCh0R2KD6l0ylfsy/OY+8DSLkeP1i1FAeKDdDYWIpGaoDCXrE9aEH15kG
	 RbKO5zZG/aWIXqUQwIpnVL6VKEqr+2KXH8Xv5JhO7xqkSq50QYS6Z+L6M22OaREpXmNz4
	 akSUGHqmxuAhs5bx36BvP8QWSJ1R1urnxsvnWE5IPZoeUqCsFBqPZICtuxeDtFoNYVt1o
	 IMcA19CsYLqjV0VlXcTrKckO2Pw+/B6k2kgmFWniKfLLeyYBBWZ+Xg0I94snmfoJk3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486342;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=7eiq8hgJpQgShiicvJNGopAP8fnWf29xYGrj02v0idM=;
	b=P7UT4lXdbu7meIgFRIj2QxhhCsLFBzLuPLjxy7rwF9QmucO1LMmJJ4dh7NuWGFjZkKao
	 GHB4eF+NTP33h+8xUUYBqpED1VGRMxpKBVYx1sTXU+v6pk/M6QJrV/hQeazcHzTdsevEa
	 r8XoFKmSPvVZ/uHyScjGWmw5xTVbG2kAa51LxhBCqMpoXZlL1b055HG2pTlOO9DYX0kxT
	 baPK56aOh2HXFbNu0uVOw3aIshv0n9SksSAc/nA7318iBtvPuAptyeZbWGwHhKvH4rDl0
	 WKM7Y2S6ZERxi3pnWBSXdvCmh8Ib28s3QoMnY8wW9vWfB+oeYiTpEo+TD9Aq4F60CBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=N2WpPiSr;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97643606A322;
	Sat,  5 Dec 2026 15:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97643606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=N2WpPiSr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796486331; bh=7eiq8hgJpQgShiicvJNGopAP8fnWf29xYGrj02v0idM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N2WpPiSr0Dg9OtAQJRoB6q/AN0jI6pxNMxUWszxtQQnT8EIw8wAbTjYwcv2m3Vdpp
	 /u2jTZORCLEJ9EuckvVfZRYwiCAQ1uOdIieJbA3PXje4GmDjBwZptM+0pw91hvrwvs
	 mlDHQ6p7eFD3CMv1vAyEXnrZ3/3PVBVOPxZrbDVM=
Received: from [192.168.123.32] ([122.191.232.216])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id EB0A2669; Sat, 05 Dec 2026 23:58:48 +0800
X-QQ-mid: xmsmtpt1796486328to5bo0daa
Message-ID: <tencent_A0D4280080C241A2C281A1152D5190C0AC07@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoedy7TXjfGMo4ru/PaorTMxM/BIcgUe6Bp3BXu/OJw9oCKc3Rxfp
	 Wa7IJtbXpd/s0/9xUC4wanjI1S6BtIZSvUbnltHe0v67GxhZRX4tvsUtQV3OzWemeXibWf152qKA
	 3Ev8dEY/uNT3Xiwne9KweHcxtDh68jkSly/q7viCOIELoqEk2adgInfgfDBFYe2rx2TxQsA87KM5
	 ptiC2Ehp28wp0rV4QiAizBdTqJJ2miKz+1/g7cUHjbN0aNAhMPTyCNifoUAA/ClcHdPva5PY8jhy
	 reKQlfI1PHIjo6PWaO5F+BwbRRJmZ4WZ9NE9M0nw6BRBHdtcUjDicA2FxLky3nbMtv+HGQf1DATW
	 o1hvyw4vsUzQ84FUQHW+MVpc0f3znmBuZ0mWbqBwv2Cg5t6XUKkvher3bt3dm9sTYtuGkOVzW+DR
	 OwvcxXlU34do5X/r2OJEHUuDlyMyEIT4m6DUTd0i1egl0qWx1z0t8iKrxXceRei5V+wv27urdivo
	 1GHcRTI0HTQpEuJ5ezKrhrsP0OGomao0revokk2nePU2DbKIt5TIWk6C7wnHgnK1DbJxTANGbBSn
	 dzq+C87BuamWEopOfq1xuV+BPxj6voZPIjVDn5lOfD/jVUydJVItLA/ClrgefCnZOiJMCRsXe1Pt
	 e+fIOwRkL2OzZhL/VCQr8a2z4L88uKvXdaE2mh0hwTASTD5ryv4p7GzQRgyp4qpG8Ny39+hnC4nQ
	 LvoLFAL7RrrhKJBaXyC6v2lGq+qYzQ0Cd5nEWxBU+K4Q4vGIgMjzQEuSTzeV7D0I18UaJMmxFIj5
	 ck/OGB6ujorH+hKs+JLJy6/Ht5hEA0syUyXZuv9zqxLMBlJfD9KBT0F7uKu/MY/lu0Onu+r4cbAk
	 0rAc4O8nbiE3oc2CmuPGsqy1w+Nt3WyANxPds95B00i31/9EiVpJ23nJHqEo4Ingeraa0s4jISmi
	 50ePj1vc4BFGAWdFF2I6PblmcqvPjIxgNMVc3qw/w0NYWXaFjk1dgrwTUC1xGLVTau7r7SnSbssD
	 TsuJYtoDFPaQl1lsAo3HlAnReq1x7IRdrsu1enUIVYQFIA5H7e
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: NanamiKite <nanami@yosoro.hk>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 1/2] dt-bindings: iio: imu: Add QST QMI8658C
Date: Sat, 05 Dec 2026 23:57:59 +0800
X-OQ-MSGID: <179648627933.547697.5623920453565024882@yosoro.hk>
In-Reply-To: <4ba2e87b-87f1-4cbb-9bd1-daded02c579c@kernel.org>
References: <20261204085504.184447-1-nanami@yosoro.hk>
 <tencent_022CC05CE10211C280F48ABCE864A0552A06@qq.com>
 <4ba2e87b-87f1-4cbb-9bd1-daded02c579c@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Krzysztof,

On Sat, 05 Dec 2026 16:32:39 +0100, Krzysztof Kozlowski wrote:
> > +  interrupts:
> > +    minItems: 1
> > +    maxItems: 2
> > +
> > +  interrupt-names:
> > +    minItems: 1
> > +    maxItems: 2
> > +    items:
> > +      enum:
> > +        - INT1
> > +        - INT2
>
> lowercase int1 and int2

Will change to lowercase int1/int2 (and update the example) in v2.

> I assume these are really optional?

Yes, both INT1 and INT2 are optional: sensor data, status registers, and
even CTRL9 command handshaking (via STATUSINT.bit7 when CTRL8.bit7 is set)
can all be polled over I2C without wiring either interrupt line, and many
breakout boards leave them unconnected.

Thanks,
NanamiKite

