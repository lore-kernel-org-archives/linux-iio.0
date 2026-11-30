Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998877;
	b=qvEyyWXZDT4G+V2MN7PPCpyAYRVYbKd29fW7ZKEqbPTKhalCAJQtdxY+xP1yobZCeJ5G
	 W58AE/5j1Re8M8KX+fVqPEQnv7xp1LSV7fUgwGRmwjJJ6Z6G6F7dnEOIanr8EH6OlXIeN
	 nlqVCtZSr4TN0KfaS+ZSV8kRyZcCI38GUtc7ZBvwGeC5ZtMWjBt8o/FPQH6M7WZ83xdSB
	 CRCdDYNstdeu90XUIjvfJZeKSCOdurkvaM5meQrUrfoxgQW5PedOObx8ozg/yda2UgAPq
	 RtElnGB4PuTggGPGEIcDyr5EDd3T/ZvYb+qa8jPCaO3zY3AYV/AErlZgfBysybX+wlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998877;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xkvsi6mMqLcSQVytDxjV1wF2Ez9RycEfn9kTUG7LU8w=;
	b=EW4DxwwcOhocBXZx8TdtPMVY+ljDXWxTCC8o/04LwW1t3AtPgVfYdJP+zkrdGma+zqK5
	 vupNEwZpqX4GWaqtKtcQT9v7NiM9XoI60Tb3f6YIRMt0zxZOwqakBa0f4uAzoSgYtlVB4
	 rCycXeo8QZSdljcjJBGGLGVYfCLpVCPg41kDWcR0DVxmtX46xOYZ5ys8fnlizFsGCCwsy
	 s2fpK8btfbXQuMA+Ds3NbWIrybaG1Q46VPq34m6TEmI5949B5ED3I2TynHMZY/hHNLZ16
	 c6q2YdBU1cN08Qhz5Oyfr/WAOY61t08xWHud2JoZ9fNzVW39xIUQQtgESMF7Ki98t6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEpSImzD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A852D606A31C;
	Mon, 30 Nov 2026 00:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEpSImzD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7CF91F000C1;
	Mon, 30 Nov 2026 00:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998877;
	bh=Xkvsi6mMqLcSQVytDxjV1wF2Ez9RycEfn9kTUG7LU8w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aEpSImzD206WnK9nIu0/rIt2fqz9F3VNSPhJGbv0cX5v1VTsSDZEA6Xje6EDLk6ON
	 Wf/Gd9j4JARAgzaLrwue0CjXJkVIbqAiY8HhbsVkJISNOIscRuPxwmFsJuXjNin8Xk
	 Ms9MryitzN5XHZHt1OHIylYmVrWVO9fuTs5gv5VKINuvq9extxoCTZuprlLhqmNk7j
	 tpUh3VTWxVlNNekYDfrVaKmBEe1vWK93AwC0eZDcek/3wIPzHtFCoIErmJB9lBnnAW
	 w9BswqUZ19aFPdOZeDDTxsxFHAXVnrqOn6sznvm1ZMNCGzmjdoQOD7BaiPg5zaOMpd
	 lCm2cKUzQATYg==
Date: Mon, 30 Nov 2026 00:34:29 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] iio: proximity: aw96103: fix diff sign, missing
 config, async config lifetime and event values
Message-ID: <20261130003429.56d9f42f@jic23-hlaptop>
In-Reply-To: <20261128115144.557411-1-kapoorarnav43@gmail.com>
References: <20261128115144.557411-1-kapoorarnav43@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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


> - 4: kept the explicit range check rather than FIELD_FIT() (Jonathan):
>   on 32-bit, FIELD_FIT() shifts the value in a 32-bit unsigned long, so
>   high bits fall off and e.g. 16777216 or INT_MIN pass as fitting the
>   OUTDEB field and are written as 0 (1020 such int values for
>   GENMASK(9, 8), 16380 for GENMASK(13, 12)); on 64-bit it is exact.

Interesting point. I'd never looked at it closely.

I wonder if their is appetite to fix that?
Would simply shifting the the mask right instead of the value left when checking
the fit do the job?  That might end up more expensive if the aim is simply to
avoid overwriting other fields as the compiler might figure out how to combine
the guts of FIELD_FIT with other necessary steps.  Perhaps have a play around
and see if it manages that or not?

What do others think?

Thanks,

Jonathan


