Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626879;
	b=uxnNl3Bq7qGfNOHfOQX/HNb49FmgnWf3V86z8e4B7G88EcXa1whBnSTk9nch06GzrLD1
	 uyCaEVj3513C+qStXE9gzx8qfB/7agyJn3XeY09rKuX6g0nXsNKt4+B9Zt0TJZp6ciCT9
	 Uvw/0d5hquvk+9+SY45/opPFJd2UCa5CMm6HmZy8vPgLuxLPWcXNbUCEqpwQru2fmBvLX
	 eg13faDPk8BBuejQIrNQzBGTUHDepSyUOvWBdo8ZM528JrtM+T7XLSKO6CFvQ07vVgfo4
	 WeWbJ8talCOGiSRNC3XetdhFq3fq7ppBIvHatublR8QP4POpLindP0GsAcXVyHkqlAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626879;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=Kg0P9QcMIkrGEUMMGwcJbyU4BWwFT/JxheYkqmJVsvU=;
	b=5oOWdAkaw/g2HMxVIwu4vCDo0XdjtZXhLbFlAixiYxM48ej7rakDPPUTU3C/Ow/kRjV5
	 7RBq1pc40pE5YBD1+ffxlr1pI9I56eGoC+r/ldN3jiUmuuzAScDKRUyrzuT3xI+4+u4Hi
	 EM2xIgrp52LJDOsSC2VjrqTCmlpoUw56gafmQG7aJL33UoOZEZn6kRuyi26X+eE9GLKRr
	 7+5rfJzplGrNSPS2puk/C8O0kuXnSELi+6Hk++Yr0cizVa06i8UdZgsm9NRMKLiivvgvO
	 b4AiMOzB1yU4QvhnFdzukjbUcjaIRP+Hqlwyr4rytfs4Z67epB9XKIxVwfn5dQpMkEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=henneberg-systemdesign.com;
	spf=pass smtp.mailfrom=henneberg-systemdesign.com;
	dkim=pass header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=mgdr0ffg;
	arc=none smtp.remote-ip=212.227.126.133
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1928606A321
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 07:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1928606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=mgdr0ffg
DKIM2-Signature:  i=1; m=1; t=1796626876;
 mf=PGpoQGhlbm5lYmVyZy1zeXN0ZW1kZXNpZ24uY29tPg==;
 rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
 d=henneberg-systemdesign.com;
 s=s1-ionos:rsa-sha256:c9JFHe4LdSTsp3RsHEFYZbI1bVAR
   6aA+yTN1xlfj+2WAIV7U9KldYWSAREQoEFrEMXFN0eYgDz6HN4OXM+ekMibfd8lCQc5Elm1liNl
   VwYySLXiDU6zfvE0xfCGTlIkkUpgMjMSnKEZNgI5RsEY44JMTxPCwLqjVx/jxmDZzMpAh6SdJgB
   RqFx71K/RecyZdamA7n9qVNyH2Nvcoeg/KMNIqCCvyr0cfrv9jTK5oRaUIOUrRRVXMZLbAoeKUQ
   sBId6DvWaqnQZ18lTcMt1ecdDsIz6CDd7k3VWTkM4n0k3nNq2oRXZYUU3g9yyw/jryqFmnV3jKs
   VGAMsnAjHA2i1A==;
Message-Instance:  m=1;
 h=sha256:
   Qf/Dk9kcV+wt/2qBpbXxaqYQWA9m2G4pFZNxZnVJPUI=:
   qVF0NC/WoIUIZOyQUQw8qgKDCHrzOTG1jNHW1WWFaNI=,
  sha512:
   Krxob5cHGg0LeLQTP4A1CLlXyOdfjUR270V06OZ0SpaZVzSGO//6ZUoxdtvkF72w87XzUCsP1HO+obHRNlOIxw==:
   GuJUGdI8NZM0bTfpfk/w0E28o0EegPqC5s2SeshW4W8or8ybsFQ1MkqBVbEPr0Xa+03rLqg9QiFeUblI8gPisg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=henneberg-systemdesign.com; s=s1-ionos; t=1796626873;
	x=1797231673; i=jh@henneberg-systemdesign.com;
	bh=Kg0P9QcMIkrGEUMMGwcJbyU4BWwFT/JxheYkqmJVsvU=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=mgdr0ffgjLRM8feOv69xh7lJusgi4iH57Yaqv94FC0BwTdGlDThixa/TWOrXgnZO
	 LPtvYE4Nk4SLPFUcCp8VnFwxbJoPC21+ZvIrVSnxOInyXzTwr0x2j7hOb0AMkurHA
	 4q5PJlGH/w2S2dJmvCGWMw8I6I+F2DX2xVPF45D8LiD39WNbwj/GvOZY1WrOdEVmn
	 TIQiw3bmCzQbBJHFrc854MD5bOMbT+FI5dvEkj7X1o8eK6Vo7Wbn1eZZBMkZffC/O
	 GNpj/ixp365XAAFDxYmhy1diNrTUBSZX/ivHg1kikEAYzsWVyVuoh55fWHUYkG0vi
	 VSiXwKvFmbqmWKaMzQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MKbPg-1xt5XB0pAK-00JcR2; Mon, 07
 Dec 2026 08:01:13 +0100
From: Jochen Henneberg <jh@henneberg-systemdesign.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>,  David Lechner
 <dlechner@baylibre.com>,  Nuno =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>,
  Andy Shevchenko
 <andy@kernel.org>,  Philipp Zabel <p.zabel@pengutronix.de>,  Maoyi Xie
 <maoyixie.tju@gmail.com>,  Andrea Merello <andrea.merello@iit.it>,
  linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: imu: bno055: Fix reset pin operation
In-Reply-To: <20261206005505.7dd3ee3c@jic23-hlaptop>
References: <20261204084844.141321-1-jh@henneberg-systemdesign.com>
	<20261204092525.690676-1-kapoorarnav43@gmail.com>
	<87se0ds4g1.fsf@henneberg-systemdesign.com>
	<20261206005505.7dd3ee3c@jic23-hlaptop>
User-Agent: mu4e 1.14.4; emacs 31.1
Date: Mon, 07 Dec 2026 08:01:11 +0100
Message-ID: <87ecbtbmmg.fsf@henneberg-systemdesign.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Provags-ID: V03:K1:lxc72Y63SPOP9PcsbRkTdQf6jGhhXxzY8VGVv12V7LEME3CPNLH
 bQL3577H69fCChMWAtBRSxPOrrVXr6A1bI05u4IJ3FXP0ySEChM3OoW7vDmXurFQ1i7qHKc
 i1VlLDaoxAhZCzUO/g4B0rbcAXzxlmLUgJN0e0udUFdH/8ywkojDfPKZnJL1/AWwCfskABU
 xLFe4enrulzPtQHuIWRlA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:tPNWgtVElRA=;NkpChiQK4bZSHsZ9WWpAnBZI0Qd
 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
Content-Transfer-Encoding: quoted-printable

Jonathan Cameron <jic23@kernel.org> writes:

> On Fri, 04 Dec 2026 11:52:46 +0100
> Jochen Henneberg <jh@henneberg-systemdesign.com> wrote:
>
>> Thanks for the quick feedback,
>>=20
>> > On Fri, Dec 04, 2026 at 09:48:43AM +0100, Jochen Henneberg wrote: =20
>> >> The reset input is low-active and this is how the dt bindings exampl=
e
>> >> configures it. However, the driver code treats it as high-active
>> >> because the gpio functions set the logical state not the physical
>> >> state.
>> >>
>> >> Instead of using the gpio the driver now probes for a reset
>> >> controller. =20
>> >
>> > Thanks for the respin. The logic looks right to me now: reset-gpio
>> > requests the line asserted, probe deasserts it after 5-10 ms, and
>> > bno055_system_reset() asserts then deasserts. It applies to
>> > iio/testing, and checkpatch --strict and a W=3D1 build are clean.
>> >
>> > Some comments:
>> >
>> > - The DT still describes the line as reset-gpios, so it now only work=
s
>> >   when CONFIG_RESET_GPIO is enabled (see my reply to your question on
>> >   v1). Please say that in the commit message. It would also help to
>> >   say why the driver switches to the reset API (Andy's request) rathe=
r
>> >   than only flipping the values. =20
>>=20
>> Would it make sense to also leave a note in the bindings description
>> that the gpio is used by a reset controller? Because then it's obvious
>> that a reference to a reset controller would also work. Or maybe add
>> such an example to the bindings?
>
> I think this one is common enough that we typically don't call it out.
>
>>=20
>> >
>> > - Fixes: and stable. The reset-gpio driver only exists since v6.9
>> >   (cee544a40e44), but the bno055 driver is in v6.1. If this goes to
>> >   6.1 or 6.6 stable as is, the reset is silently lost there. One opti=
on
>> >   is a 2-patch series: your v1 polarity fix with the Fixes: tag first=
,
>> >   then the conversion to the reset API without it. Jonathan may prefe=
r
>> >   something else, though. =20
>>=20
>> Will wait for further feedback then.
>
> What normally happens in cases like this is we add a comment to the
> Cc: stable@vger.kernel.org # Requires different solution before 6.9
>
> General rule is don't bother expending too much effort to make a fix
> easy to backport if it has impact on how we fix it today.  Just do
> a separate patch to backport if we need it.  If you don't care, not
> your problem to do that though!
>

Understood, thanks for clarification. I've sent a v3 for this patch and
will send a new patch (which is the old patch) for the version <6.9.

-Jochen

>>=20
>> > =20
>> >> +#include <linux/reset.h>
>> >>  #include <linux/module.h> =20
>> >
>> > Please keep the includes sorted: this goes after linux/regmap.h.
>> > =20
>> >> +	else if (!priv->reset)
>> >> + dev_info(dev, "No reset controller, fallback to reset
>> >> register\n");
>> >> +	else
>> >> +		dev_info(dev, "Using reset controller\n"); =20
>> >
>> > I'd drop these two messages (or make them dev_dbg()). The driver
>> > already warns when there is no usable reset method at all, and
>> > otherwise a successful probe shouldn't need to print anything. =20
>>=20
>> I prepared the requested changes for the next version. I dropped the
>> messages, I wanted to remove them anyway, just used them to get an
>> explicit feedback during testing.
>>=20
>> Regards
>> -Jochen
