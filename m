Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234616;
	b=SDMelOPCrXqcFiyLipvx5lziN0PC+U81MI4HkqyakQ88sMazKnQwGoftNwdZ5dXU73eB
	 blQ/wb7ga9xlQsN5xh0JJyHLLpz3OiZ0zc14RHruCZ5sBsS4NRX51xyN+oBNO+7MS3Jlp
	 hTm0IUMeqg/CeYqF5c0DDvCcDocleFpGfLpLu9dAz2o+Wo6HolI8P7++k5jJnk5KAm6a4
	 dajlN6yMxQST3O4hBQy6H/Eh5/waoLUzt9BHyGCEgDg+jB7hurEAGlY2YF/QOIdcXlBy0
	 HbNtk+PB7ca8rYc8KKHVCWyoG8f1sPx6bXrCeT2eutLBb+5YEB3PJPSqBsLzWn1x8Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
	b=NcqCjw3V7FeJCWucIuh/q3ZPq8iSPusyIURXV2qC9NKtN90r8AeMjNpOVWwQ296EYh6r
	 JMVEKa+GowVx8Iek0pL2n57Lclx39Vu3wEySWDhqFsXOx5i05xgi2l1QjEUiTeAhNUTSj
	 EbIcsQLMyz737E/wHw0QVPrnRYVDAnnbHVh4SibueAb/Hl2eT9o3JO/cRQ6jFyMXhSqgS
	 wyxeBHpFtQW+KZW27cNM6HHRYju3WcFzE2PlaAj7i75y0Q+KKSzkhz0fvILZiGwcLejCm
	 ScVFJdNtxnh+Ypu3IDcahfjrSeMpAy62qbiv6Y0sQwc08/qiEbC4Emkp19LlXSSjk/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mh3DTH75;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88220606A331
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88220606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mh3DTH75
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21317395e9.2
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234615; x=1797839415; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=mh3DTH75H2aot69Byb9lKgwRDc/KD1jWlxSu7qKaNZzt9C9Nasa6+qpB1lqOBaLyRz
         iwrkpBerBDrbUpm115QZ93MLsgqezonlNSAdwCwX+8uJKOzlR6jtAW77wsi9gyvhjd6Q
         IWV/aIKg+as/09mINSE6cnRevFCZVCHb73Qc+blUKd77jGqWff2YeE06p1D21Lg63jSK
         cug1XRr5YJgojfhi5g4lyoLx985Ilv7hs31o2hWQST27XaurS5cMobE7mSdE1DaM9jDz
         8tXcT6E6znY+f6JYA9PRxmZa7oujKOR20hsGJWrEaa6U4w4ehtlz2U2bKMwXkglLe8QS
         2xsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234615; x=1797839415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=vVBX5yT+/vZrn0EKFqJnoJQlPDrL3aEIQLogZ+2sL0QIdG9A8fj4TKge4iQu4UOv6r
         yHfmqvmdgglE2BeT5tWjcgxPmk1FgCaSf2JM5EV2K2Bb40TZ+Lj1txpuiM5yQl04MnoG
         0TVmr/HvB3C2HGfk4aMOPu2c8RlrZfnD685B3W3h4QlljtXiQprW3Ofk9H5cGL0KFrWX
         TOweNbDlFg8yWd4to9Ui7LadiH2tJsqharcYFzPV2+D6Yairk3ke+20rFm/laig1sgWm
         9E51fP5fU+nOefQmTFf8sDD4SaIffbt7P8eHc1yB2Tn+Rj5y4lO7SsaDva6BLoT/xrJb
         HG9Q==
X-Forwarded-Encrypted: i=1; AL+hErGWLsBcFmSY/WCKqE3druQMepC3Oms0VhMQ8X4w5Kdae9ER8vSp8r4VnvEYsbkywvbAQpyurrL/UYg=@vger.kernel.org
X-Gm-Message-State: APuU4Z95vaqwKT2A0t+6HqDsngX844ZQSUvtLQWjG8uPQbdvpfw6dvGk
	TGK1GW3uglvF//ZYBDbwdOi+gbN6KIydMIZLWBxrfA0PpkX0gL/l8WYRGXA8f4umxyU=
X-Gm-Gg: AZFdTZe8nYbXaYuDzVvcVu7/A9QxoCx61nnUNDnbkM99UqeYj0rmDzAqsdJ2Zbs8s2B
	iGW/jkf4BMk40gMVO91fZplSEOXvhXitem8wI+AUOvzNFvXnyntvGKl9MN5FvpxILJ0IjiLVEE3
	9AkLgeLCDynQA2lS/dBxTy7uwdR901/Bu3MMXLUWOMITYIqmfAKCZ7JHNN9FX/Hzjq24k9BL8Ys
	KRlb/BJJ8RWIu5uWZRkMmMr5R8vcINIu/9LyVAEhiQAlov35OqXNj9Ku/26HXHldQXO9HfpbbLZ
	FreUUqRxyaQYas0tlUaxeuIEyH6YTxlaWvpzWozB4McHYtd7p1iB2SGPY6dEojpUVjaNgf6aask
	urOI/ZGSX05jXex/zG/WrCG0V4kck0lX52hB1HirtNCEkUFMW10DuMJfl3nGiO3yKKZDjt2/HPS
	68UKhOd6plpJN9BtpwtzlhklFDEzcSK0q//cj8+8ECQ7pG3aReVjKhBQSmvdszBGmGeV8zR1mwS
	ArJipxtupc6dioDWHqUCyedl4eyMYkRgCrZXTo/mCc33FCvhF6/MMj+YgrwJXfxkAvLimXIDgAR
	Fi/z3ImYWXSX0DOPUWyG4urxsY8OoNkZGs1lQkWSpQn5rT7OXfeBDjBGm3eo5FetjqZfiJ8nPWL
	ITOACZNk9o7uLI3VNRXwcSTefI+iGv3xPhrJjOw==
X-Received: by 2002:a05:600c:e548:20b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bc39f8ebdbmr44643465e9.30.1797234614863;
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm247573985e9.14.2026.12.13.23.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Date: Mon, 14 Dec 2026 08:50:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jjian Zhou <Jjian.Zhou@mediatek.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
Message-ID: <ax-feuhKmIGi6P5O@monoceros>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xfzwolfmk46w6trt"
Content-Disposition: inline
In-Reply-To: <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>


--xfzwolfmk46w6trt
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:04:57PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

Same as for your clk series here: Please don't include
<linux/mod_devicetable.h>, <linux/platform_device.h> already gives you
of_device_id.

Best regards
Uwe

--xfzwolfmk46w6trt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn7EACgkQj4D7WH0S
/k6HjQf/QK/RWKTqwSeuEaHulwR1NwhY2yIydR03UjPQ5oUN2+/67KISvMGCCtzt
wBQwjUzzOZ0gJ59zcNwop9nGNiUM2ck5HWcQlpdmoZMf2LFrX22Wf7dYEWhmjbeq
QB8hs2j+rqyfB71YFokQ3TvY1wYs0BzevpBM3LF7kuiY8qEMRUaGZn4dly606nGv
5p/rK9cnjk92Xmu1FpMoIJg+MDXfFS/I8z6wmzwws12QTv46XTrmz5aM5uAwtR2G
PnBtIpQ52B1ri02YnTAzFMci1mdO3G7tJdkYgSYQWb21stvQTWSghGvC3FQ7W63A
lxY1MPSJizcQj2GudrLXqhmmwRVaxw==
=bvda
-----END PGP SIGNATURE-----

--xfzwolfmk46w6trt--
