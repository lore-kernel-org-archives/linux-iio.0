Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507063;
	b=1/L746V3KuUOboyyMj8WCthlB1l3+j/3bSGu3hGyYDuDod7Ka36mpzAN0absfpDnwt0o
	 ues7JRV3x7H0oxz8ss624Qz+2e6WaN3MvFz77biR79i2t74X+xCE3Unc6f6TsSdhUxifu
	 gqVkJRfcz62POh5WY1I9UH2jeelHT5dWUhKdJJnNl4894FP5CsmKaO6mFL26ToCNY0iBJ
	 g75MYwfvQVVUF0HRFCookz830jgmqYSKMJ0YyG6+3xn1YibYCJ1c1MIIpxT85fquV2/OK
	 AtXaC38kff4LdTwXZUcGVZM5CohZbYSGjF/Af+Aiy58bS668bBFhYkR7O/W6sKPqBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507063;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OV36PMd+KswujpBlLIB8Wj0NnSn8eLIl4MvXPzp1+3A=;
	b=ekw0oL1bgIMHyXiPXBTmkwdCbEjpx9fBIt3iVgrjoJytqGo2vqWKNdiuQRWmDGtiROrO
	 jIbCQY3mzhSBCUpTBh5ycMQwFGkyQpVrv1s3iatz5lDKCMDChyBGUDreroKvKlHUC4Gh9
	 AKc84nsEQcmnkzRGoZRdP0hCochn4PR9/v7AAjr6MCYN0twDIcYUYB77OWO2NXfNtMYCh
	 qV3RTw8ckaCEwfb+jJU8MHSVNIl14bDtkLuxzRfo6JVdmOeOQeHXqwZ4uW6sVvuyHjKNy
	 27nAWEKg6oF3MDdQYtv55TX2JJxFxIo0meUvzhMDqNxqAPwu3FOsVnUgE1m+RRqNilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Maq2pzdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76648606A329;
	Thu, 17 Dec 2026 11:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Maq2pzdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DA071F01564;
	Thu, 17 Dec 2026 11:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507063;
	bh=OV36PMd+KswujpBlLIB8Wj0NnSn8eLIl4MvXPzp1+3A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Maq2pzdDqfJ1V39TcAq9921arDAE/IS2N8CiDp+yZ6OZnRGB6MbsO8S1A+CslYm6C
	 XjQYX6r+wuqswwTfNIzpAJOnBLs0yru/tj6zF4sqNmWsIOyNqWYSAEpAXFiGIG8QIy
	 L+ozgjdV9+rB+TkiZSj96A1cPsdbb9JAFBjTMeGL1wLAnqUjtPBAq2hVFr3eI0u3hO
	 YeCl/k+X6u0dIEP6fDufEb3tepRDNWtePU3t//redYzzQcAq2Xg/8BZVnESf8wgH8r
	 cXIXVUOW9kXGW4CDUNxAuAQsWqXq8NXjb3185B/pt4JQo18QQ2g8FYankkl53XDCdh
	 4Sjg5Yku3SeRw==
Message-ID: <7bd97278-1ac5-455e-86d8-d611652d6b37@kernel.org>
Date: Thu, 17 Dec 2026 12:30:58 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 3/9] iio: adc: ad7793: follow IWYU principle for
 includes
To: =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
 <20261216-iio-adi-legacy-platdata-v3-3-4c998810324f@analog.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-3-4c998810324f@analog.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 16-Dec-26 13:01, Nuno Sá wrote:
> Follow the "include what you use" (IWYU) principle: drop the kernel.h,
> sched.h, slab.h and err.h headers and the IIO buffer and trigger
> headers, none of which the driver uses directly, and include the
> headers that provide what the driver actually uses.
> 
> No functional change.
> 
> Signed-off-by: Nuno Sá <nuno.sa@analog.com>
> ---

Good. Another removal of that god-awful header.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

