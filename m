Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981729;
	b=N+Ew0caxtICJJw3bDKeYntNZkBj0ynSfxGAI0ivaLv56dH7Cga8PPqXLYmfv2RAp8KZF
	 QbNhiSktsG6D9fvnRsi0L8M5AqWEYxrfggJZIM1ADp5TBchBKa9YPJPphZEIL2UWiPTJ+
	 886hLBSJ7ucfvreXTJtWwFybj5zZ5xMGm1s0s8/gTeX0xzKoCrZzihEStuWZvSUoie+Q4
	 pFK8OAIVANGL9vWkH7L4+Mzxo2l8CtiuVCLChOaEEaGTf5vDFJ0fhAKfdys6iu4rOpCYb
	 4NrEc+zXo/fe07JprYUX3+E4r7SNJ3KOSCda3bgpqK3kPfjEUBrxBiLeZcYH16TIyFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981729;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dZa/Kh+tOFeo4tynB363SiM4f7GilZaxrmiBw2VA534=;
	b=k7zk+r75whJ8WrOpC2mLYD4MOP9Wrst0Rcf75+09yyQyVfrKyC6hnoWk7jzLUK4hsvA4
	 cggQ7BqavqpL0A/8OUvvT8kBxNkTV5pAvumoQ1N55ZEqMX+fstcRveddVJolxbZ7efA9a
	 zJxIbtRvFBkMbGRXv4Jl+zNpiuwHgFZ5kVL8PBnTTJv36C6bZYK/ZUfM4qLnyexdV9y4T
	 gXntj879rB/OADr4YtTu67FXPMdp4iLrYLXhTplQcF7C9HbnU5FIm+RtPhqy0FwoXWjeZ
	 27NB7vz/pqHGTDI6nalu78zhGooSLtDf29yZWhbEkbEL9xcZ0oOEZWyvFVOhOpG5T/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFOw67hN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818EB606A33E
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 09:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFOw67hN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BF9C1F0093B;
	Fri, 11 Dec 2026 09:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981729;
	bh=dZa/Kh+tOFeo4tynB363SiM4f7GilZaxrmiBw2VA534=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YFOw67hN0pk+t0jtMxkUss1ibs9tAXopeiMXk1UMMhExDDMEVgPb2BirBz1XAIVTa
	 Vw2Px1k6pJ+CiXDeObS2v5zzuyUgE7uxsMBUsCQcx4OCmQu4AiUAWv1jOtF06D4X44
	 1iFVjHVB5uIXpD5vzUk9kQ5ohe9CwxgA80UOyHnkFz6s4DBfDTvRIt308rFQi+ghOW
	 0Jd3ES8gxb2bC6F2IJohSeJBOAWN3yPpQgtXcfJGMscfnM273OEbnW5EBIbJTtFZh3
	 pZZh4r3XVDP4fk4jAWulWMgXP9TdNfyVdkkgNXRVZ3p6eTHNb+BVMgluM31q2TdAGs
	 nBtJzj/nIUowA==
Message-ID: <a22f1583-01ae-432c-af2b-0202bcd22431@kernel.org>
Date: Fri, 11 Dec 2026 10:35:26 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: adc: ti-ads1018: only set MUX for voltage channels
To: "David Lechner (TI)" <dlechner@baylibre.com>,
 Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>,
 Patrick Edwards <pedwards@ti.com>
References: <20261210-ti-ads1018-temp-mux-v1-1-54f6bbcef070@baylibre.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261210-ti-ads1018-temp-mux-v1-1-54f6bbcef070@baylibre.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11-Dec-26 0:01, David Lechner (TI) wrote:
> Leave the MUX field at 0 when reading the temperature sensor.
> 
> The MUX field was set from the scan index, which is 8 for the temperature
> channel and does not fit in the 3-bit field. FIELD_PREP() masked it to 0,
> so the chip got a valid value, but only by accident. TS_MODE selects the
> temperature sensor instead of the input mux, so set one or the other in a
> helper shared by single-shot and buffered reads.
> 
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
> ---

LGTM.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

