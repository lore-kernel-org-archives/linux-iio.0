Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851927;
	b=yPJQ/qHJ6iM1HdNI1JRlEisEmfXhuqj8X6Uo7WaMp6nFyrIxECNMBg/ifXe0n3MjA7Fl
	 Hk4yvZ6h12w720Z0WgNprXayuxpSChe/YrYuRrodLgqWKW1cLODCfh5IrIIveZFDQjUmy
	 7X+XuFIwoBo4rt7eXgg60+STN5AX77SkFtkPoYNiBdidNhFxzf7bvor9co81kKngBm12Z
	 kGIN721TKjFQVMyEgoYCrQqjvKhD3GAlXP4R9lARb3S5q78mrgAvCvCb8hBuF4polf/RT
	 38OZBXBaz3fIuoL/F9OEbA4dmMf5NMjOlnTWh5M9t+3bQLpGkUNVCZ0ktDoRrhLqovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851927;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/L+nIjg2pobH8Ps9cZLOu2wcsOxCB55Oq8HEiH4Kixw=;
	b=Y/4DflzBuvhrLgsfDTguT4ofxjWpolbvMru1vogTHGUn8sXpzQs/lL1vTPm40iGpzfbP
	 JrWx9b4tt6Hw3n3AFTw6W/mAmxFzPNqkEXFM11sQLrOWTKoBVXwpQj8bLCYPHtA9eFfRZ
	 1v7tN2Lew5MKnheYWBiC7UKIBkIc5U+c6L8S7e9R67cy3vmCjxICHJ0IwV32yogfzAjXt
	 h/2+pvZ8D7K7ZhF9fRXc8UmmSxkhGa15Ky7zdNgWBtZVy+qZEUZ56CVSaqf9DKRoRX4/3
	 5QchHdf83jc+7K5v94bahqE2RW9eWXYFXQsyLeWJKIQ5IX3Sf7HCBkoPEAV3uFMvDVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Oubox8is;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50935606A31A;
	Mon, 21 Dec 2026 11:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50935606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Oubox8is
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797851925;
	bh=5OUqATtSb5sGC4IOhc8ODpgQa2HfYWF/uVVJcH8qdmU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Oubox8isyHiox55aEphG53dC91zCuWeIPJJlkxmxm1NVwpNUcVlpRvotLf8lB7WMY
	 rz6wPltczI/TjAHU2/G4l4jKaAK/mnRoCJkRxWVN6TazeB0ejoiTP29Ht4kh6XT36g
	 2XoWadhQkBJG3WI+r+zjlIBc3MR6/p7fQDLCYYSugnJhHTUV/in3Temb6G/MJqIn+b
	 +pewp0CFfUbpiY/K6mdm/z0vYadryBiHiAwHOAvYRUnWmyMhvflEN1N+byKA9mVwgP
	 GUYLE0ejcfPQ1lsC1yMHyAw/gYRGKWr/kVzDxSTHz1J0BfexqN5fTDhUMxmbQ/9Kf7
	 3IT2+Mdm38dXw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1B53217E0E6F;
	Mon, 21 Dec 2026 12:18:45 +0100 (CET)
Message-ID: <5a862955-f9a3-494f-ae3d-dc9f8f9d41da@collabora.com>
Date: Mon, 21 Dec 2026 12:18:44 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] iio: adc: mt6577_auxadc: modernize driver, add efuse
 calibration and mt6768
To: rva333@protonmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Zhiyong Tao <zhiyong.tao@mediatek.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Ben Grisdale <bengris32@protonmail.ch>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 16:04, Roman Vivchar via B4 Relay wrote:
> This patch series refactors mt6577 auxadc driver to use modern kernel
> APIs like devm_* and guard(). It also adds calibration for mt6765-compatible
> AuxADCs for better results. While thermal driver already has calibration,
> it applies only to SoC-wide thermal. MediaTek boards routinely have
> external board NTCs connected to this ADC. This change helps to provide
> better thermal reporting on such boards.
> 
> Tested on Xiaomi Redmi Note 9 and Realme C3.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

The entire series is

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Thanks!

> ---
> Ben Grisdale (2):
>        dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add support for calibration
>        iio: adc: mt6577_auxadc: Add efuse calibration support
> 
> Roman Vivchar (2):
>        dt-bindings: iio: adc: mediatek,mt2701-auxadc: add mt6768
>        iio: adc: mt6577_auxadc: convert driver to modern APIs
> 
>   .../bindings/iio/adc/mediatek,mt2701-auxadc.yaml   |  22 ++++-
>   drivers/iio/adc/mt6577_auxadc.c                    | 110 +++++++++++++++------
>   2 files changed, 103 insertions(+), 29 deletions(-)
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261217-6768-adc-fe52a201a959
> 
> Best regards,
> --
> Roman Vivchar <rva333@protonmail.com>

