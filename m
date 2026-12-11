Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981213;
	b=sKyQolqUbKGUvJXNCAfdV84LX3XrC1fhMehcar8BYI19ECHvwIVfBYtLIgdVPfc+V5To
	 N2NJl5CUteXeUe45pgReWsrC6EAUca8pc28+DTqC2fFnnFymout3RRfPhn182Fm+Ph34u
	 pBKmcdHE9bZ55LaGqbKX6q3OTg+4lhb19er9Gr5AVD2rzf4YxM0qRgGmnpBkBqSSlkRGI
	 B655+RVyPLPLw+gYJGW4VUG1uOTCql8a2GvzazWtlOUh6T1D9CYGlRKP2XAF3OyMQYcUR
	 XffygqRv4CMquehtf4Qf7bzzP293BjtdCYqO0uJoVbDXEZB9ZwnboVLls6zQkCg68zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981213;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VgdWknRYV5+g1gdNlwXy/mE1P00LLjzukJNx8nYXVNA=;
	b=5h4aup/kXV/ViTt7ErHQrozKgrtvO33idopRVMvrAnB0ZS+lMA16ERRAth/gUCo4dbS9
	 AWr7z49mWsM4dW+4OWG6QpKKq6ZwG9ygEKAU/M4Ewz8pg34D1vSW0sgQ/JgiUcgkYWWWk
	 IryJkBF98JS1QuqOqus+h/5PHpkvM8/eXtGI916qv/sSoqkC+vsvHGihTAhVRu2vOiIxN
	 BmBTpgG/d8rryLGiNkYSi98IYx3WpYdwTgvBR67KIRtjuWuvpK2mGWL0qEUJMMgLO0g44
	 CvMhu7AbB5cKywcdTCl++ehf4FCtTMSpulfzmaK6J0MNq8BaCNvgzxckF/i7Mlpo3SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCDeB5hZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D3E606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 09:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCDeB5hZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E6B1F0092B;
	Fri, 11 Dec 2026 09:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981212;
	bh=VgdWknRYV5+g1gdNlwXy/mE1P00LLjzukJNx8nYXVNA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GCDeB5hZ2fkbRKG7wKtYqjaM/xgMLKrM2AAKugPflh/We1KwfW7Cfvn4XMzuIOovB
	 52QMm6icmoNENhHf2956YZyTc9X9Q3ickGOegr2di8E5VGBg4pYLAr0O3Ag5FkP1Yv
	 Ti8RuoxfBlRms+kaLK0+UY08v88fB3v/tNcJPG+rOKyyZUZTPm0XeorjSJMB0Vn7bY
	 E9xFte2czfEEHoMC9Iqdh9kF4EQ1KG9QORHzd4ADVUEKaVWU0wMsMNvgikpARK3/Wx
	 HbZ+/qzjP8I8mnVA+a3NiW0not0mPy3SajTFVxWjMQGGHl2UttCiQddCZezoLzSQZJ
	 YNFNbwQ3hCEVQ==
Message-ID: <3d9bd1d3-1920-4789-a828-00dca6c31e4c@kernel.org>
Date: Fri, 11 Dec 2026 10:26:49 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 4/6] iio: potentiometer: max5481: Drop variant enum and
 use individual config structs
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
 <20261210-b4-max5481-cleanups-v1-4-3a00f695be41@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-4-3a00f695be41@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 10-Dec-26 22:28, Oscar Alejandro Sánchez Lucero wrote:
> Replace the max5481_variant enum and indexed configuration array with
> named per-device configuration structures, passing their pointers
> directly in the OF and SPI device ID tables.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

