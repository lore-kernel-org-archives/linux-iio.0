Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620751;
	b=Bo0QtKhx4awUPo7P/20WEPIFYRVoWoWC7KdyPxeuPIwKreQXJDyDSjd82/mfRy1tfYCl
	 4t3yfvigdiiPY67OnDcZq6e0n7qqPkZBIpPUhHzC20PdBT+pNY3bRiBEdVP0/eSSl3Y0z
	 sfMLrjClSm51Hh3vcUxb9gy4/j48aRRu7W+ZY3gqgEKuozMQAKxx8XJ9NM6JbgllT8h66
	 aHJ90Fc+kdiWtBD/wco3YtBpxWuXE+Gp0tZDKrLQYdbfN2ejf7YgluYAZPI/6ix1Rxvhm
	 upJj2OvsjP5GO4K7u4Vl+KxLRRndHIKam9UKPl/gQBE+bCFZZF5H3iWcVW8iDrS7NRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620751;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=75Phg5PxlTNMi7qsk5lE9Z/DwZ1bFtMftG9qTnPiaRA=;
	b=eRW2nJM03RkEdMXQT2vahC7kIRLHX6B6wywOemQ8ZjjVC5cQOdLDfoA3bsop+8yVMccU
	 //Y2UFexeZkn4UDdOhJoiPe+3SNmOdiFV7rVS7s3kv4bc8KoDb0MCAnBACS1H7ocA5poW
	 3h26fK5Msbm8NyBz0041jnK0m5gN+P+zSb7sBDYtq+Ag7oVIMsXTarGeR4TsIIKpl1R+O
	 dlE4GJzB3js1pWlodsjOC3d5bUTLcBkjOuKr620dk8O/aBmQN6ltihqAh9+2sFh91WXpt
	 ItDSAx30BaaITwrXOWpLOblCBVSNE44h1SpnGOxmTTEWvelyjO5phDSSJX1CQggj/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLj3B05i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA18606A31F;
	Wed, 30 Dec 2026 08:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLj3B05i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFA9F1F000DA;
	Wed, 30 Dec 2026 08:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620750;
	bh=75Phg5PxlTNMi7qsk5lE9Z/DwZ1bFtMftG9qTnPiaRA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VLj3B05igK54xi78bWMvBV6hnPKsN5Pap7h3ZKIElUyGwoQSZHqeCPfi/hU804jx+
	 Eqz8wHI9rsAzNI+lxeJl+sX346Jd3otBj3Yf0wxgDxvUPxAJs9xi9UEK5cKO61gsKc
	 xmHRadx6i3gyRAPSHo/+Ra4iMzHfByMe6SLLRIdqDl5GCxPt48FwFgWM9e9joKjY36
	 gAp1rciAB+EvTasUDU3mG87liaPXyOz4aTkocOh56YJx222Mcid13xMrmdLVyKcycy
	 WQeL0zL8W2kSx/j1vwA3tsJvekCHMmWjepscG6BcUjNyAvcnrg9fZ+YDDRZqEucXxO
	 IWA65sJW/tOKg==
Message-ID: <8d8bedd8-156f-487a-b42a-f236d97c8185@kernel.org>
Date: Wed, 30 Dec 2026 09:52:32 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3] iio: dac: mcp47feb02: fix powerdown state read back at
 probe
To: Luciano Nery <luciano@lucianonery.dev>, jic23@kernel.org,
 ariana.lazar@microchip.com
Cc: vidhu.linux@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261229231620.428139-1-luciano@lucianonery.dev>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261229231620.428139-1-luciano@lucianonery.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Dec-26 0:16, Luciano Nery wrote:
> At probe the driver reads the power-down bits of each channel, but it
> derives the powerdown flag from the mode index, which is the register
> value minus one. For a channel that is powered down with 1 kOhm to
> ground, the default mode, the index is 0, so out_voltageY_powerdown reads
> 0 although the output is off. This happens when the driver is bound again
> while the chip keeps its state.
> 
> It can also happen on the first probe after power-on. store_eeprom saves
> the power-down register too, and the datasheet (DS20005375A, section
> 4.1.1) says that the nonvolatile configuration bits are latched into the
> volatile ones at power-on. Probe then reads 1 for a channel that was
> stored while powered down with 1 kOhm to ground.
> 
> Use the register value instead.
> 
> Fixes: bf394cc80369 ("iio: dac: adding support for Microchip MCP47FEB02")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

