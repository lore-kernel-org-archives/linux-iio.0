Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576290;
	b=XIqj2gR9GqWnoVrCECaN3X7wYovKoyY5gT8Hcsaeg5Qn+cowSzAh5t5jqbHIGhCWdGyN
	 JP5VFSxkVC4PRw0q9hTG2XVFEH8c7qSTQg6/jdxRRCTyK4L85WbtWd3naixRYMn4PuWLK
	 4BON0JZiKGxpqxYWDX/0rhaBSNHlcS4VCxTmH+zS9lV5imQqeXY1nr5uHk42AKeLKoKKz
	 uP/6F/UwclSE3cC/OTQcerWxTIWMESD4DQuR7rObQpJpW5xr3r/hKuOT1Dnex225WNlWi
	 YWLtuv5XEljOtD4FCglkBOhmWJHqMQIRvHrCSk/DSZhBpIItOESRNW+RoIcQHOFoTSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576290;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/JDVM9jrePfKSSMNSG21Af6erg+h80Gf3BfWuR53VGA=;
	b=mzY6IUVOtJqe8MvlGo1Y48iR//+0lS816WDMzIdmoaf5vb1tvu2mo7N7baQvNycV0MCE
	 8MIgqi/SUxM5MdSmlUKMo0fYJU6M9MLuX4IEOGBXZlcmtSWTAJAkmPTVSxYnw5o8ENWBZ
	 jNHNVJNc1gO1CL8HjooB9QHqILxkeuG8YkVg2Rt/blY6ZrnYBLwFGR97rV6kKSY9UvOai
	 D4ssNnTF4Ic7TthzaHTFFlAkxfbfCWqF77rY98aM1uBazfvni1j9fzcIXKz1M42YglY+g
	 2GRt+UV0ZohuaYx0kMfKP+hfVpgiChlzN7JEcUBhzXe+xBqy63arQ34T8F+xE0Dfr8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYpS0x2O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F6D606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 20:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYpS0x2O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52CE71F000D9;
	Tue, 29 Dec 2026 20:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576290;
	bh=/JDVM9jrePfKSSMNSG21Af6erg+h80Gf3BfWuR53VGA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NYpS0x2OCJnB/8LylxlTEVjueLstiNphrNDC3o7qKLlN6YwfC2J6umY2FGl09COZL
	 Uty71c4AZcp5t77HQauL26a/kMegjhP+VPRdCL0cBWzBukOHJGKIIwbizHv2dYzJ8N
	 l8JYGosVmUyw84tNInyUizrHfDlwKW9Bj5Qe26bwUlCjxN9WOsu+ZtWTAh0rC50SRO
	 FkAYOxzpCskNY+k5CxRt7YWZZzZZa/1thtjY1yckefixAmIUKy5x7xaXRUOHduAlj7
	 HB1/ZCbnuYHTSvSmiGPYh+wKnQXeIeP38nfe5m0c9j7T9svkJPSuaAbkQ2XaAOJFaW
	 J4LJGzNYyVynA==
Date: Tue, 29 Dec 2026 20:31:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Javier Carrasco" <javier.carrasco.cruz@gmail.com>
Cc: "Md. Istiaq" <istiaqmahbub84@gmail.com>, <linux-iio@vger.kernel.org>,
 "David Lechner" <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>, "Rishi Gupta"
 <gupt21@gmail.com>
Subject: Re: [PATCH v2] iio: light: veml6030: Mark ALS_INT volatile and
 precious
Message-ID: <20261229203121.4e6825a1@jic23-hlaptop>
In-Reply-To: <DNQA6UNNAODD.123IFHA99BOD6@gmail.com>
References: <20261220111542.13918-1-istiaqmahbub84@gmail.com>
	<DNQA6UNNAODD.123IFHA99BOD6@gmail.com>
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

> 
> For me, it's fine as a single patch: the fix is only complete if the
> register is volatile and precious.
> 
> Reviewed-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Agreed. Applied as is to the fixes-togreg branch of iio.git

Thanks,

Jonathan

