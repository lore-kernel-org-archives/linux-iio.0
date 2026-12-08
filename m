Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743471;
	b=uJwDALCo0r0H3PTzBgwqljzzxl8DxURam1SK+r65bhIsQQYzx4k6vk9bV++6S36Hf6Gd
	 cE/7Pgkq9tc/5S7c/L97c68XCrBM+XrKDHSzR2ZYu8PYc+WOOa2zVRdWp1LWPgW47cXpi
	 t6NtBn73YlGE4vzFto1pvFq4LWwVIclUoZWRrv3VSHPH8nuocVdHyko5z3ZProbVB8yHe
	 rfbt0TB4Gxx4uMz+LqyottCcY2aU3pKp9FIh/CDHLJntW8bWnqvV8gYHplhIBIE2D9o8p
	 Ah6PwMRoH+U4WLok5gfqlF/GQWHhbJP6VmDMlKqDMeHC8iqwf52axZ1fLaCSDuefg7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743471;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O3IWCS1zOqGlK0U9RMMrRiYvnKW4C2hzUdKuROwSlBU=;
	b=NB7Wpdw6wR6dXNBbDaDhxOKkdlBvSYLvOXUxexqVncxBKSK2j8Ag0ajHutq9pc622qSe
	 JF4G/vExRuromyQ0/UMwwAKL7DhwXJsdac3d/+zCSVmT42qE6oGyeREqv5BSRahW7Q/4A
	 5SZ7FBDAi6mGQf2MD5i1DViwWJqlOFIwvHLvWFK4tyBZLkwupBlZgGWyjAwCQ4cKXSh3M
	 UK8Ur30cSBLkAb5qmNHMdeV8d+ECQTQJmCmJOOorpVPRpF+NujN8KFTmceDHA4SItHFEr
	 QSLFVYl4K8jTTNhPNMhtvj6Tt2UeEyX/Hgp6oJqDidk6lm4j2YyzV58pzLAtgNOsKNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyOYWEHa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFAA606A681;
	Tue,  8 Dec 2026 15:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyOYWEHa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F0CC1F00936;
	Tue,  8 Dec 2026 15:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743471;
	bh=O3IWCS1zOqGlK0U9RMMrRiYvnKW4C2hzUdKuROwSlBU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IyOYWEHaaC4Rf4UrCoCqxPoSShlYL4/Fk9fwYnBUSE/ZvmEISVYs1TRpWqtrJOISn
	 +Ny+bwwLP+CioNNMigzojxAumRX8MIapgVRfwj5apv24U0n864SRuAtnf5j7i+mUUg
	 5V3MtJns104wtJMMgc5+re9E7D+noLj6Z6rTHNI2ltKlNgSa3bI2M9rWekE+2QUmiH
	 K2cztlOBIWdwH1F3kO4KkuggfsGHA/8sfsM9VDrwEXS+T7zrm1wAjdx76P5xE3kN3x
	 r+sQpmbjzWyBi+W1P+S49pruedZOw6LwG9bRBF9GbN/0PrUGeTALLafSFivBLHiiNy
	 lz8GDfX4MV1DQ==
Message-ID: <0436a455-f964-4225-a75f-13e4709a1a47@kernel.org>
Date: Tue, 8 Dec 2026 16:24:27 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 0/2] iio: adc: ina2xx: Fix capture thread delay math
To: Yu-Ti Kuo <yuti@eastwillow.dev>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?Q?Stefan_Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>,
 Arnav Kapoor <kapoorarnav43@gmail.com>,
 Andy Shevchenko <andriy.shevchenko@intel.com>
References: <20261208143119.679788-1-yuti@eastwillow.dev>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261208143119.679788-1-yuti@eastwillow.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08-Dec-26 15:31, Yu-Ti Kuo wrote:
> Fix two delay calculation bugs in ina2xx_capture_thread() that can
> stall the capture thread and hang buffer teardown.
> 
> Changes in v3:
> - Put timespec64_add_ns() in patch 1 on a single line (Andy).
> - Replace 1000 with NSEC_PER_USEC in patch 1 for consistency (Andy).
> 
> Changes in v2:
> - Split into two patches and shorten commit messages.
> - Explain and add an inline comment for halving short sampling periods.
> - Drop v1 Reviewed-by tag due to splitting the patch.
> 
> v2: https://lore.kernel.org/linux-iio/20261207141441.7488-1-yuti@eastwillow.dev/
> v1: https://lore.kernel.org/linux-iio/20261201172037.107305-1-yuti@eastwillow.dev/
> 
> Yu-Ti Kuo (2):
>   iio: adc: ina2xx: Fix 32-bit overflow in delay
>   iio: adc: ina2xx: Avoid negative sync poll delay
> 
>  drivers/iio/adc/ina2xx-adc.c | 17 +++++++++++++----
>  1 file changed, 13 insertions(+), 4 deletions(-)
> 
> 
> base-commit: 2491ffb7ce9661fca8ecd40c74dd3e0e8dcef646

LGTM.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

