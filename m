Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217678;
	b=WSWJlbqQwjaLJd7dfmxk02wtelM2mWEtw3bQPrQnZXyEhyv7YEBpRz3G94J9VuCCDRRi
	 eRe78NAOEFp+d5rDEFcBcFmQlCOxvcDvlN8dMaMRl+8eh2wP9TA0IEyZVhmRXWMeuFCaK
	 LKbGuQ6qrmuS75aNngb7CSWuoy8KkGuok5l1z4vUfB+T85W6X8ZvJg+XEiSfgE15Rwcz2
	 y2VS6ki4YQo4gTNpod8B1BkC2l7dofQaG85G83VmaL/9+I12YhxDeNdcbx/dhdTs8hAOx
	 x2h0MeCmgz4Fy7FQpXvb0evV+mzV59D46o7EKjdhuGGDyFE4pGHmBy4bG5sF60XL2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217678;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dBaiHd/biTYKtD4fG2lGQqxkW2eGY0ncoBuetss2qDM=;
	b=lsCm2Ii88othP0+dZbU5s3lcHkG04zb78aOkUTQEtMVIUFja9uFW4QmKfzFuDeoOpUUe
	 Za2FPgL6uDpfUf50SE2IbDbqoIowN0TgW1P8Upf9WAToO5qqefSA7iCG7QfatYX/sZdiZ
	 DSHFjYHJ5ZFHgcsMEIewBc00mMaHExFV8iLGaqkaRwWYWd5GBQwX21xqSRwgUrcPDnryr
	 ou8pekmeKFerZs/2cVdsrW84yzbsbe4VI3TimhQfKNE35qVIUoASrHb7y2tFYbYl2aMPO
	 2QCEge0zCsnzbUMibU6jHu6EHZV7+yqXri2XDbghna4jix2HLu5LlfuMD81YM/yMINg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTxuhagQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E14606A31D;
	Mon, 14 Dec 2026 03:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTxuhagQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27561F01563;
	Mon, 14 Dec 2026 03:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217677;
	bh=dBaiHd/biTYKtD4fG2lGQqxkW2eGY0ncoBuetss2qDM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PTxuhagQSr8Y1SeXPJESNsu9j8AE/BB9jaYhNJHGscDcetUYPtnVkvRRKG3HNka3J
	 sesX5ZHpUPzAUvgTfuhwdJKT7AJU2gSi3Cs1xgq7t0iGKWhpY0SqmuSwybHuDryuvt
	 OiTOcY+00/Re1vuIPPmz4NrY3dwLqlGnkpyzRmHQgP36t5K58nFIOrAwpciuL7mjRE
	 RUbbmuMOAHPjtPMFpZdAK2zht7QRH2PnTuwSn1XxdPSZT/JP3ZWBSY2NVnkl4BE06i
	 c5iq+ee7A2qCxPz0kBCD/BhJOQNJtta6jyABzs5H1WnQVUKBC5p3u+qZBpmISjYw7k
	 xlE8fMsi7VbFA==
Date: Mon, 14 Dec 2026 03:07:50 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: robertijtsma@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@intel.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 2/2] iio: light: add ams OSRAM TCS3430 XYZ and
 ambient light sensor driver
Message-ID: <20261214030741.38385070@jic23-hlaptop>
In-Reply-To: <328308de-a7f8-41db-8d02-ecaf137c5633@gmail.com>
References: <20261209-iio-tcs3430-v7-0-f38e5faac109@gmail.com>
	<20261209-iio-tcs3430-v7-2-f38e5faac109@gmail.com>
	<328308de-a7f8-41db-8d02-ecaf137c5633@gmail.com>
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


> > +
> > +static int tcs3430_apply_gain(struct tcs3430_data *data, u8 gain_sel)
> > +{
> > +	struct regmap *map = data->regmap;
> > +	int ret;
> > +
> > +	/* 128x is AGAIN = 64x plus HGAIN, which is only valid at AGAIN = 64x */
> > +	if (gain_sel == 4) {
> > +		ret = regmap_write(map, TCS3430_REG_CFG1,
> > +				   FIELD_PREP(TCS3430_CFG1_AGAIN_MASK, 3));
> > +		if (ret)
> > +			return ret;
> > +
> > +		ret = regmap_write(map, TCS3430_REG_CFG2,
> > +				   TCS3430_CFG2_DEFAULT | TCS3430_CFG2_HGAIN);
> > +		if (ret) {
> > +			if (data->gain_sel < 3)
> > +				regmap_write(map, TCS3430_REG_CFG1,
> > +					     FIELD_PREP(TCS3430_CFG1_AGAIN_MASK,
> > +							data->gain_sel));
> > +			return ret;
> > +		}
> > +	} else {
> > +		/* Clear HGAIN before AGAIN can drop below 64x */
> > +		ret = regmap_write(map, TCS3430_REG_CFG2, TCS3430_CFG2_DEFAULT);
> > +		if (ret)
> > +			return ret;  
> 
> nit: If this for some reason gets delayed to the next cycle, and if you 
> need to re-spin, please consider using the regmap_clear_bits() to make 
> this more obvious. (With no regmap cache it probably causes an extra 
> transaction on bus though. I still doubt setting gain is performance 
> critical? Unless there is something I don't see here - which is quite 
> often the case. :) )

Let's consider that as a possible follow up.  Whilst this is getting
delayed to the next cycle anyway.  I'd like to clear the decks a little
before the holiday season so applied to the testing branch of iio.git.

Thanks,

Jonathan
