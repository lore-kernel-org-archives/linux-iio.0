Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783767;
	b=AXeCmAVqWu/U8Meu2SU8zCyJdHyCw0ILKYR5LfRp21HYU+JxitINNrt49QmUbsJlGVo0
	 I/oFkXXP042CIfXjxMHaUQ5o40HFlskD8tSR0I0vaQsGCTlyXsE48qyzTKKG8d1Thq7ww
	 sEoP3or09al2UkaCnuqCsnU8Y2qlGNP4faSc+rsCflOCnqP9te0+l1RekJjOnFkwZoC5b
	 m9H61SkPU3Cb4gURjWMix0jUZKtbDox+hi0KuCCr40ocFuR28J8csGy8e2KToS1oCvR5m
	 hwqmjd29x2za9gNIOspHbuNiyUOxvaqoxH+PEP6zDReSUTt3VGCDutRq6sbWpxsXRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783767;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u332/u5H4cSGe97nriiAvjpwxTSefURPj/bFLST6w40=;
	b=Mun5ZP1kVzcc2prefDgiX1sqZhfze9rBKv7ryE5pB/R6GfvBbDWxVUmCto0kXuTm5thU
	 He+HiBzBVi74SQzpXcmsez237ULzfOAEgAI2hF/Hj0N54GytXqMTC8Y6F8puiPQ5A/a8z
	 3nfQTq5KG8KXSTWO7JSDdq1HLKewHt0o5SbmwKEPkGoLEDYg5w/LkVpm8K8IDBemsxsXb
	 GCMdEhidc1Lxf/sFflrzZSnZTB4gJn7O5NVc9PjYEXSs5w6ofSuIsKF5QOTZ0EZ3TCWY0
	 vvflh33turDievgKKKEJ12rcdTFUgR5wE2gSaHx/wIP9FNw7VZ/ib6+m7d0Px8Bkwkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X1z/EH5g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12530606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 16:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1z/EH5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C1B21F000D9;
	Sun, 20 Dec 2026 16:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783766;
	bh=u332/u5H4cSGe97nriiAvjpwxTSefURPj/bFLST6w40=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=X1z/EH5gvAohl4fyS0pZiMarAHCaLIc+av52ZBJbn8UNUiFZChrsfcJbF8ESxptBB
	 kdkvsXeOlbHmsqBkbC3WgNebPbfAOgy1Wz3e6nDUd3A0AFfMuh18AjYqz9bMTmrcR8
	 Lr1ywwugRdDbW9F0CVgyXrt9fnH2DWwzrBGXmRBvE7KTg4ul8yYL56nF0fCYHKuqXS
	 ygtPgfh56HR2WGclnJJTEn1lCZvaJMAnIqqY6hybdjJlmH/APO3LFZ+zzf/j9DLeRV
	 UjMgCG7LhTXV+bwgow7UUtw7po9ChPrRneFVhEp74NJJ0FiIEeC5gTeriAz2zQjxPC
	 ML2zKSmDRvZoQ==
Date: Sun, 20 Dec 2026 16:22:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Paul Louvel <paul.louvel@bootlin.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Kevin Tsai <ktsai@capellamicro.com>,
 linux-iio@vger.kernel.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 3/3] iio: light: gp2ap020a00f: use
 devm_regulator_get_enable()
Message-ID: <20261220162238.6dac1661@jic23-hlaptop>
In-Reply-To: <ayXAQObxaubHMf0i@ashevche-desk.local>
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
	<20261218-iio-devm-regulator-get-enable-v1-3-b00a80ef4864@bootlin.com>
	<ayXAQObxaubHMf0i@ashevche-desk.local>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 01:22:40 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Fri, Dec 18, 2026 at 10:17:47AM +0100, Paul Louvel wrote:
> > The VLED regulator stays enabled for the device lifetime and the driver
> > never accesses its handle after probe. Replace the manual get, enable and
> > disable calls with devm_regulator_get_enable() and simplify the probe
> > error paths.  
> 
> ...
> 
> >  	regmap = devm_regmap_init_i2c(client, &gp2ap020a00f_regmap_config);
> >  	if (IS_ERR(regmap)) {
> >  		dev_err(dev, "Regmap initialization failed.\n");
> >  		err = PTR_ERR(regmap);
> > -		goto error_regulator_disable;
> > +		return err;  
> 
> It's now
> 
> 		return PTR_ERR(regmap);
> 
> (the dev_err_probe() conversion is left for another day).
> 

Given the driver already uses dev_err_probe() for calls before
we stop using devm, and this now extends correct devm usage further
it would be fine to do the dev_err_probe() in the paths that now
directly return.  Not strictly required though!
