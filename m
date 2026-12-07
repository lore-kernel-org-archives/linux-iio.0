Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664748;
	b=pSz5RED9PJCez1WduTD6FYoCGJ094+6a5mhQUNziMxYiNEryNhdOWTInD819bDKvAGzX
	 FKW63jMoGuuXJA32yJvXeQ2aCBQh/exUFg0cjUj7KvMJKMXT5kNzJndPl5AAy59/9vQFB
	 JMyWBdEmvG1SxbFRDPCq4APydzsNFahs9Eo7zbcd01XZi902voD5RVPMl4BXniTsZj/mk
	 IVsDSyZmzYtZzKIHu71kS+IEPZKJns6NgcVcW4UoZSoaGeVP0dfiLfQcu2WxlTFKoe/p8
	 7PPVpNHqYnVNc3/3C8VxzPbWll7SB7uTdQwqyqKzkkIqKW+tXEeY4moD4MeJhZ0clsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664748;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=9MBmYP+Ve8Ow5FEaDYNXIctXnm3994DUub4moFUEyjo=;
	b=dWwfWZENZULA77J6P/YD+KsfZKBesAZ4sgXhNCSdQkSDSSsR+RJvXXMuY1Jaaa1YDmAa
	 U3hDlPtK0CYWf6xOHJruprp1CdLDUb0tdDdZJgGyUvopKvXKyF3eMp2MoIGs0mkXPPSq9
	 iAHt7+zkI5nH6l/OO9j1ENWBWiSDNFL9uh/lVoL4KNhgkCTucFhaPC7B5icTM4g0Z3aCA
	 1L2wMfEd9F446eAvl+pjVCqh889CQzIEv84J1ceKN1PeouaDmlU50ME1uyOCujW/hg4db
	 yqFCkTG5f5YchG/o+rAygvbH9HavDUg59R5crmJ9JvKaITItr4rb1GB41uYgFOGxT1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=henneberg-systemdesign.com;
	spf=pass smtp.mailfrom=henneberg-systemdesign.com;
	dkim=pass header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=iK+rWb2j;
	arc=none smtp.remote-ip=212.227.126.131
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DAE606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 17:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=iK+rWb2j
DKIM2-Signature:  i=1; m=1; t=1796664739;
 mf=PGpoQGhlbm5lYmVyZy1zeXN0ZW1kZXNpZ24uY29tPg==;
 rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
 d=henneberg-systemdesign.com;
 s=s1-ionos:rsa-sha256:myRyVSpKptxtWsXivE40frTfO13s
   wb+CE+Cp5jJNw9v2oCANOS+Fs8U7sd78XZJHrEt9e1SLGuTvaHo5n75Mv6GPC8mvuDFyhhT1Iap
   uY0H4yTxnmYzScpyKCuT2lU6HZVPBYtW9VRa34d8cxJ8Gh3aMkdzvHvgKbHeleYJwqe4cwcgRNU
   YQTdtvkvF4KnnO+hYK/B8ht824OCGdE9YN6MNIX9r8QtiZvcdU7N31FAYCmMIzXm7gWPeesH8BK
   LGWkFtu10dtIJNKwIg1HE6lNQp9AhQRJ0HKu2fPBi3wMGjJdIs+kXUqRHbm7gxm2/bHfPIwDbKj
   nJRAg0etInaO6w==;
Message-Instance:  m=1;
 h=sha256:
   MlgOGfRV9y7RC75Vw+5rTzXp2D32jGpuwOuDYtub4Kc=:
   kx+0l8O3RBoZo/YI+Yq6VwApdYLb3nQejedtYSoxLv8=,
  sha512:
   o2lX92xH5O0OODJl0ujtChjfs9ZE6xd6u/FaHvXTG07y5O7QbGqdAYXvv7xeVCvf+DzBT0ubyjXUHJSBJucMBQ==:
   r9zyDga7JLVGP3sRVm3p0+nE3BiBdHwjNB0W+gxA3i2NcCUhe6zqmk1T6HfHTiEl1PjaCTRdzVpWvGZDykxLYw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=henneberg-systemdesign.com; s=s1-ionos; t=1796664738;
	x=1797269538; i=jh@henneberg-systemdesign.com;
	bh=9MBmYP+Ve8Ow5FEaDYNXIctXnm3994DUub4moFUEyjo=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=iK+rWb2jcD1uGozHHWHmG9OlBzsUzbzQ6YGbs6DkZfuQkfUk7mVlx71oqgzWVvqh
	 38dq6O3bxyVTl5h0U6+j0Mb5oeOxrJXN/jJAbKl/4C1pI6WYqmk3vpmOmWELeAZvA
	 eOMlRL79Hfynym5J3xI85SaNFkTK+U0r0SKaEQN/9d282vmI3l8li8gOqOb0eVbYU
	 66E3QvbFSdYrN2qLRMhwF466z0/vFcDDGiU6CmW8weceMeDjjCO+doMo3YnAOaazQ
	 bD6DNlbTpw83PM/NuYaXjEZ/2wdPAbjTkvUCIUscGwGLBpoPhNdTsG7EbEkCxiSNz
	 dcLp9I8mdQ7bLyaVFw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue009
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MvsN5-1yPpiP0g4d-011RCb; Mon, 07
 Dec 2026 18:32:18 +0100
From: Jochen Henneberg <jh@henneberg-systemdesign.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>,  Jonathan Cameron
 <jic23@kernel.org>,  David Lechner <dlechner@baylibre.com>,  Nuno
 =?utf-8?Q?S=C3=A1?=
 <nuno.sa@analog.com>,  Andy Shevchenko <andy@kernel.org>,  Philipp Zabel
 <p.zabel@pengutronix.de>,  Maoyi Xie <maoyixie.tju@gmail.com>,  Andrea
 Merello <andrea.merello@iit.it>,  linux-iio@vger.kernel.org
Subject: Re: [PATCH v3] iio: imu: bno055: Fix reset pin operation
In-Reply-To: <axbTkNlLv729mtIc@ashevche-desk.local>
References: <20261207065522.3946-1-jh@henneberg-systemdesign.com>
	<axbTkNlLv729mtIc@ashevche-desk.local>
User-Agent: mu4e 1.14.4; emacs 31.1
Date: Mon, 07 Dec 2026 18:32:16 +0100
Message-ID: <87wlpl9eu7.fsf@henneberg-systemdesign.com>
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
X-Provags-ID: V03:K1:ZcQNy28v1LQs/d0MLZrgaBhMO5PZCVJOCDmFm6ryFx0PPUwQL2q
 MRyRu9jS/c9l7jc9FgIpZMyQldhYA6Xi+vTl4/akjbHxmb76PuuCX/PJIchGJ+O2q554j88
 OK+ilKOTFqaZ7kfZ6duDE6+u5QTuftxJs/wThyoljzJ/+Zi89LpKSc4MC11y9ACzoYRgoMJ
 8jYlZ/Wea9YG8Iw7KkJAg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:DcJJnSLcXiU=;FxPa0Q9q4/zVNTlvCW7zk0JudXS
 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
Content-Transfer-Encoding: quoted-printable

Andy Shevchenko <andriy.shevchenko@intel.com> writes:

> On Mon, Dec 07, 2026 at 07:55:21AM +0100, Jochen Henneberg wrote:
>> The reset input is low-active and this is how the dt bindings example
>> configures it. However, the driver code treats it as high-active
>> because the gpio functions set the logical state not the physical
>> state.
>>=20
>> Instead of using the gpio the driver now probes for a reset controller
>> which allows using shared resets. The driver also probes for a reset
>> gpio if CONFIG_RESET_GPIO is enabled.
>>=20
>> Be aware that old devicetree workarounds using active-high
>> configuration for the reset gpio will not work anymore.
>
> ...
>
>> +	if (priv->reset) {
>> +		reset_control_assert(priv->reset);
>>  		usleep_range(5000, 10000);
>> -		gpiod_set_value_cansleep(priv->reset_gpio, 1);
>> +		reset_control_deassert(priv->reset);
>
> With reset APIs in place do we still need those delays?

As far as I can see the reset-gpio driver does not care about delays. I
didn't check the delays against the datasheet since I was expecting that
those are good (and they work for me though they seem quite long,
especially the wait time after deassert). But I think they are needed
unless we somehow differentiate between reset-gpio and 'real' reset
controllers.
