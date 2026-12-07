Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632922;
	b=qO2l+Sua3MHA9ntJP5IlNKJYCAxOHmRrJukIWVMkY23LSRgw3RAMGQjeS6A6zaJyVvIy
	 DiH/GizqiIZ+V8qtaKkPKiMMGicRkXbEuH8HxHzkRu7cFrvk8iQH4HCZr6jLMhs6GxoeL
	 dq2rAa1Io0MpJ5XjLBC6JFTen9J+fPXM0n9X5hoWlUwSDb8clgytWHhpxx/iiqIVsszog
	 nkDG8+ix5iEpi7Vz5i/b5nSyWqvqK7lVxfpTvVeDP/cbmFtH1zLYaY0HSFeTrkCXhpRIQ
	 OlVFOBuTyQW+TE0gFhK6LKLgsD68aewJCzpuhFrY3yebydc9R00ltLvNMSb4FT88eiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632922;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zCiXhZrQuWTLfkjF7lpA27BFN4bvafWDhLVlrfgMOU4=;
	b=eks4KR3GJITbfVQXxhHwYFe3e29HKJ8fwHwhXJP2WPsvATeMet5yxvTyl3QHELAbt03r
	 qCx4SjjgA/Ng1EdeDfieVHAtgjnKLz38z8v3MlV8XEGJfqd3ZHv0SQ3Z+auob1KpWJ0nU
	 xE8ET40zf+/VDM0gIQAl3XgMgfuYhx6lYPBHPgHuTewYj6sv5H71MX/LMy1mdBN8PF15p
	 CAt5CSYmwlbqK4jF/vKcTbanRfGadwksTTJYSqYCNEezGdUFpKCwj4mCOUvP43rbfzAXw
	 Ag7NuZSdYkKsoPadyqAQE4cgo0QeNulUrtab57G5iEZr1aPoMUTO9q5ESV+B03EJ03A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYJTZIxL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCB2606A31D;
	Mon,  7 Dec 2026 08:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYJTZIxL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFC7F1F00936;
	Mon,  7 Dec 2026 08:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632922;
	bh=zCiXhZrQuWTLfkjF7lpA27BFN4bvafWDhLVlrfgMOU4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UYJTZIxLIE24egOa6fT/5+OqYHOekJjTviYd3/2CyaK99N/PYhzehcN9hmTuN2eEb
	 Gr/EYAjgpYiUEcoegCvuLbfkZoG1m3G71bu9eny3njcmzOUOtX6c+oaeSLOxqtPY7M
	 nrnwf5cnF5UZuj67ZkqMa2L+CThh47QJhdE32IahT/8D/ZVq2e7OcK7rbcbxf4NCaH
	 aQxE82sL3Ib62XhOMq3R3TrC6rYpKNdg2WvRkUrU0bwRRdg09WuHsPUwk3X1FYpePC
	 FnDuVYYz33C0EdkR2kAJAzZpexQrIQ9ui/33WiLURgh8/Gnj4chaq41IZvRcB+4jFZ
	 45QeLVLZZXyRQ==
Message-ID: <2c067107-75fc-494d-9fac-7cb65befb5cf@kernel.org>
Date: Mon, 7 Dec 2026 09:42:01 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2] iio: pressure: bmp280: fix bmp580 buffer channel order
To: Eric Westphal <bonanzaeric@gmail.com>, Jonathan Cameron
 <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, stable@vger.kernel.org
References: <20261206-bmp580-buffer-order-v2-1-3c1bd8b59845@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261206-bmp580-buffer-order-v2-1-3c1bd8b59845@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07-Dec-26 1:05, Eric Westphal wrote:
> bmp580_channels[] declares pressure at scan_index 0 and temperature at
> scan_index 1, which is also the order of enum bmp280_scan. Before
> commit 872c8014e05e ("iio: pressure: bmp280: drop sensor_data array"),
> bmp580_trigger_handler() filled the scan buffer in that order: pressure
> first, then temperature.
> 
> That commit replaced the array with an on-stack scan struct, but
> declared its fields as comp_temp followed by comp_press. The memcpy()
> calls still target the right fields, so the buffer pushed to userspace
> now has temperature in the pressure slot and pressure in the
> temperature slot.
> 
> This is visible with triggered-buffer capture on a BMP581 (chip ID
> 0x50, IIO name bmp580). On a Raspberry Pi 5, running kernel 6.18.65,
> the buffered samples decoded as about 26800 Pa and 98 degC, while the
> sysfs in_pressure_input and in_temp_input attributes at the same time
> reported 100601 Pa and 26.2 degC.
> 
> Put comp_press before comp_temp so that the scan layout matches
> scan_index.
> 
> This only affects the BMP58x triggered-buffer path. The scan struct is
> local to bmp580_trigger_handler(), which is used only by
> bmp580_chip_info (chip IDs 0x50 and 0x51, BMP580 and BMP581). The
> BMP085/BMP180, BMP280, BME280 and BMP380/BMP390 families each have
> their own trigger handler and are unchanged. The sysfs read_raw path
> is also unaffected.
> 
> Fixes: 872c8014e05e ("iio: pressure: bmp280: drop sensor_data array")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Westphal <bonanzaeric@gmail.com>
> ---

Much better!

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts
