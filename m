Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507007;
	b=QSpybZsU2THbrz4qF96qGcDNlksyxHJXxNU/LvCl2P++J7ykz0P5Dk8coMSaJFrquzdD
	 DoEKt/eZJGq6oo09Cy0d2XNWPF47yM6ZyNhG26IoCdyxB58l3dIn9z1G9dZWThowdFjtT
	 SvXJdoN6Lm5qfmqYyoXYn1Q2yoSbY/Sk9pQp8jSdhmY0d27D359oQatxXv++BXOaoNjwb
	 0YTcOGMLlPtugrSJfesvduM4dRwal8NlMDBPR/5KwFwXf4kQ08hGNHdRt/0GzuUKIf7NT
	 yGB4CDgUztxpHsjrLuDqdw/6fnJATuMk8H0hfeuWjXe0Olw1ZUGvxyyhmWVHHkqMhTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507007;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5MyL0gFVMzTajminIz9Tlok2WUQgwUoQ3OLzCXPXphs=;
	b=2wjtRFZ59pDjg5BOCVKNRVhAgZsnYC34uHpUzy2O8eqsywFrkuUo2Y7rgVL2pu0eJAxL
	 FMAmlRDMtPijqXjMnssNesYuwJ9Jo57px0zmricWKtCFiuoK/006kGk2IGKIAYPy57DFv
	 S9XOu837m058uxNyh5SAfuIl1SzHplBmfNgK3GPap1xp1fLBPSn3gZppETPzpkTKG4iMM
	 Mlr5p6kjeGFHSonmQ91Mzu3yI3kcjDv2lCNwshJGnk5gH6tRYpaS0gDBiBZQhtSdeof03
	 Nkq5zcLeQcgL09xHqx8VnbRHueTZskiap8qjJeilKK7oUUIvWw/3WPvITyTr1cKi66g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAjljoPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 224A7606A329;
	Thu, 17 Dec 2026 11:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAjljoPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572561F00936;
	Thu, 17 Dec 2026 11:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507007;
	bh=5MyL0gFVMzTajminIz9Tlok2WUQgwUoQ3OLzCXPXphs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gAjljoPEnDbl0RoVy3FYtFqCrdMbz1M35zwox1G0v0fSjcXVRseLi0xzXB0lpXlDN
	 iKl6dEmOjdU9d5oOyB5KzaqhKnq7BnJrfpf5w8Uf2FXBY+yinjtBG45fN3VNQu+DKj
	 K7DkXTm0JoXKO/PjNBT9s1zoBRyl4G5ncr0IGP49C3Xg9rFkEgWXN/iQw9P5yINntM
	 mEJ20MibTikoq3pYDViQmYs14VpBcfNJl5lk1H2aX2FRegiKOCtT7bKrwHDU43Kbck
	 dL/FCLTuhXHHJpp7/i6meyJrY7lY++58yDGqKyiM1jJCqjd6If4ryuhpJun468EghS
	 6FMkom4evkoeg==
Message-ID: <2a7a45c7-b883-4d61-9573-735fc68462c2@kernel.org>
Date: Thu, 17 Dec 2026 12:30:01 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 2/9] iio: adc: ad7793: sort includes alphabetically
To: =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
 <20261216-iio-adi-legacy-platdata-v3-2-4c998810324f@analog.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-2-4c998810324f@analog.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 16-Dec-26 13:01, Nuno Sá wrote:
> Sort each group of includes alphabetically, so that the following
> changes can add new ones in the right place.
> 
> No functional change.
> 
> Signed-off-by: Nuno Sá <nuno.sa@analog.com>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

