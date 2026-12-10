Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914269;
	b=Y5nbVggMr8Op6bmNqgAbqTp5ljdnWx3UUcTz2qP+xLg6ePJ/Zb4BWUbTT4/puJNrJtCe
	 CiG4gBP3Rr93KC+RxY93lw4Z0nagITS2WTYjCJ/YBUnGvcn9oebkXfdXzmTV7rspU9nq2
	 uwJaeLtny45YOUYXuG2cp7XeMcwC5vBEL42qcHv+PY7NEJZq+/hjx8MjnowWtFQBqlMoM
	 EQIbt/PpYA2pMQE4xUBm/Xat19jai+DuAF3LxGcGMK72vAkBBweHigdzUs5n6g6lEkXuf
	 XFwUecM5NX1eyEKuM1BKY1o74fGA05zZI18GPf2O0PclS0dLtgQssp11zHa7mSf+5JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914269;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AsIh0WMMCjtZmM3IAwxmYjeMhSnVbnHX3zCoHDZJbNY=;
	b=q7R8BNeDY/7PXVbYPmKykTjkaeAgzRNE37Zu9zR6bjWkxpLVx9SOPEFSdmQfZmdu9teh
	 Z4goUvxnIhuW0+u79xrhJwHWVEvv8lXcOd5cXZGeeMCaXxeCByO+rgoundlxuX0/eq2IC
	 c17BLOdsnMnyuJKMlValOlr8Jvg9tPbhKQg/yyYcMN+YjaJ16wAJFpsHjOeoBa6E6MRlA
	 +PIXBskaxC9qYcI/4Nfn3SejcjNaz3KTHpUHbTBV+VIKvTkCKdzMMXuytrFgtWs36Trk9
	 JLDOQ7VmgtAavsb2y3yFr50hFlLJustrzFGitqVXSOIt3qawrXwUKhFga+of/5ora3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt2Baprk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22A6606A33A;
	Thu, 10 Dec 2026 14:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt2Baprk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A8D71F00A13;
	Thu, 10 Dec 2026 14:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914269;
	bh=AsIh0WMMCjtZmM3IAwxmYjeMhSnVbnHX3zCoHDZJbNY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nt2BaprkFQpkKfGAxw3r4gnwB4JoQlWtRufPWvuCtNS/WR+zxCH9tUhX2odLoSAkt
	 Pibz06Ads91uqIeoitKUc0O2mJJlpIama/Ccz4i3JmnX3je9GVaEbq9oy5j3W+JR3O
	 7e0V1s/5CBLe37N/CSmBg7JjJfkb6BLhUYW+3ndwtUM0679lZ+7G4dXR2B3Y8QFiBS
	 EfyeEkC47cin2LK+3BIXEpkMozBd8jlpZOMBrVR2sFKeLBKXTg3j+UJ6KBS7cSOvSW
	 BHqMele0KRqj82zkJ2x+xgAt47nieXJ0kML3cVqj+qoHJb6vZQFq0ql/MZWqPM9NEX
	 ZxvmvpYimwfWQ==
Message-ID: <38eb65a0-222f-468c-a8cd-e822b8297452@kernel.org>
Date: Thu, 10 Dec 2026 15:51:03 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v6 1/4] unaligned: introduce be56 unaligned accessors
To: Ariana Lazar <ariana.lazar@microchip.com>,
 Jonathan Cameron <jic23@kernel.org>, Guenter Roeck <linux@roeck-us.net>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Marius Cristea <marius.cristea@microchip.com>,
 Andy Shevchenko <andriy.shevchenko@intel.com>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
 <20261210-pac1711-v6-1-2be708c1376d@microchip.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261210-pac1711-v6-1-2be708c1376d@microchip.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10-Dec-26 15:34, Ariana Lazar wrote:
> From: Marius Cristea <marius.cristea@microchip.com>
> 
> The MAX34417, IIO driver, is using some unaligned 56-bit registers.
> Provide some helper accessors in preparation for the new driver.
> 
> Signed-off-by: Marius Cristea <marius.cristea@microchip.com>
> [narmstrong: update commit message and move to include/linux/unaligned.h]
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> Signed-off-by: Ariana Lazar <ariana.lazar@microchip.com>
> ---

You can drop this patch now, as it has been merged as part of Neil's series:
https://lore.kernel.org/linux-iio/20261130-topic-sm8x50-iio-max34417-adc-v8-2-6efef2782816@linaro.org/

-- 
Kind regards,
Joshua Crofts

