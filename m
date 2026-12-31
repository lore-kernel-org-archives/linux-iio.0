Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721150;
	b=1nXfjMNx6HtLOVZqcVUmGW7QYyZm8SSNkEq1kCs/vigXKmH31WQo3NIsPiEsyuc7yK0u
	 3NcSVPwKhy/mKsZWRigwIkiso7Ohxk92+8N5NoZsdazlaisAPMTiXypL8d8U3IOZgP3Oy
	 99gjb9lKFpkNzfv0H3BcTOrRn31NznD1pcfy6NcExKkZvyjPSKQe4/IGbsBC+BkbwdkqN
	 j1dOgIr7scTFcf5ZhZ84zLTuUGlBf54vQB2A256b3aY4pU040wcvSvEKFp8a8QnQH7Oqb
	 wkhbqIDVPGeGgffvtb9QvvyuHJjOsg1BBcwPTDdjDw5OWhLcT/xVOxhPcxOBf5qM0+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721150;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m+MOdtH4D0ADY9FaiqGeJxGN7wkQs+E7/yLZuEZ/Pco=;
	b=NkgjhRb2ZDe04Rmw98Fv35COyNeNIWkaZInRCCz0FoEPeZVqrMWXQ/+q8Jso6KkDDzTu
	 rB6y22US6N+I4w/5DS/5BTE2Bb9efT+hUERgSo8LOJZhUW8MjqechdJT8IJZnMDo3B1m+
	 tRPxg0rVklQGjs1mZ5ERmnigf34UqnJOesiFmGgNOtzAlSBl4dwtXiDbwycvd/5en1PvG
	 QNYIYYy19Ks3KGZSjAVz4F1HDQrWohR6P2SMM+R7UQStoMr69AgpiPmaDbpH/VSjIy8w3
	 Qoregg1enTXgEXYnkQ2O5LZ5Og3erV8HMtNf2MZ9jsyowodRulRazJKCQgB87k6K7kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8aZ4aax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7938606A683;
	Thu, 31 Dec 2026 12:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8aZ4aax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C05B1F000DC;
	Thu, 31 Dec 2026 12:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721150;
	bh=m+MOdtH4D0ADY9FaiqGeJxGN7wkQs+E7/yLZuEZ/Pco=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=O8aZ4aaxVQEtq9pDBqyGl2L+0AHEAnnYTA8rV5BocW8FIgapwxWVIu9hd8vaTEjUr
	 rjF+4BeKnLXzvkbpxIHy3eGCXrM8NB13usxYRya/zTAiik1fm0tNN0y+SgQwTfzKtZ
	 qxZlxF7+AB5Pr7uMD0EWPCfp6eTvq2JUMqjqZhDQJSvT8COtU2PqMOu7P523D7WfDi
	 FdBUi5UHOtPJWyn/LqD6lppeikqt2REcPD/nV6wbLge7/1mK4ZyzSHAJRJNOAzJEcF
	 k/+YA66vCFPnBU0Jkqv5I7hwAKhSr0gUJqH2YuOH5f0jftPj9fcaCaxQ5gVe7CmzBU
	 Wh2htqloZy/EA==
Date: Thu, 31 Dec 2026 12:45:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Pablo Gonzalez via B4 Relay <devnull+pablogs.pablogs.dev@kernel.org>
Cc: pablogs@pablogs.dev, Alex Lanzano <lanzano.alex@gmail.com>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: imu: bmi270: export SPI device ID table for module
 autoloading
Message-ID: <20261231124542.31fed7ef@jic23-hlaptop>
In-Reply-To: <20261230-bmi270-spi-modtable-v1-1-ccce15a4af91@pablogs.dev>
References: <20261230-bmi270-spi-modtable-v1-1-ccce15a4af91@pablogs.dev>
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

On Wed, 30 Dec 2026 19:20:41 +0100
Pablo Gonzalez via B4 Relay <devnull+pablogs.pablogs.dev@kernel.org> wrote:

> From: Pablo Gonzalez <pablogs@pablogs.dev>
> 
> The SPI core reports devices to user space with a "spi:" modalias, even
> when they are described in devicetree: spi_uevent() emits
> MODALIAS=spi:bmi270 for a "bosch,bmi270" node. The driver only exports
> its OF match table, so the module has no "spi:" alias and is not loaded
> automatically when the device is registered.
> 
> Export the SPI device ID table with MODULE_DEVICE_TABLE() so that the
> "spi:bmi260" and "spi:bmi270" aliases are generated.
> 
> The issue was found with Claude, an AI assistant, which also helped to
> draft this changelog. The code change was written by hand. The new
> aliases were checked with modinfo, and modprobe -R resolves them to
> bmi270_spi. Not tested on hardware.

This extra info belongs below the --- not in the commit log.

Dropped that whilst applying. Applied to the fixes-togreg branch of iio.git.

Thanks,

Jonathan
