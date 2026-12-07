Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640520;
	b=y69R39mFXNE3JR0TPz3zddm+Xph/wHz2X0oX/Hyib/mzpLdpEH+N9LxLi55RTi++bmj5
	 x5R08tDvkzV7p/23ypP+CHkaWdnb8n1ELSiFAuHx9GdZ9IMy4NFVAQ7AxDwxzx213Prcq
	 OZmzNJ8xplbARER/FQI21qnHMBvESBQzs+CYx8LzH2te9m7Xx8w84JbxmvOh/GjhyOHfM
	 6mtUWcAzLTjsJ4utAcCQzRAD01dsUaXXhB66O/XQgAOmcO2xTV2U1Wm59ivItejzgi6LB
	 jIwSFud5C5tFLocuMc8btNVwfgu4a+q+OBhx+SOJWg0m6xw9q3BZwFjam74KyPtVr7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640520;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YkFAk/jLbjqD9pCzctzTYTZqOOKSiA5vdqEw0wrzVZY=;
	b=TFC+sIQj4UTzP4J5EMvCvZrWlHxUGWVOB/lHR9Va9phx/FwPl+kWS3B7PrwrV78FwUst
	 1Ujt51EGbfUDhYK/GvfU/IXr0lFPKCp+v7ne/UQ58w/7YRzXPkp+YAM7ZSKj81v1igeBl
	 WPMh+k7aR5Bu9/X9AshOc7tPx1X3un7xdl1yxG+C6iKu1voJV3V8PpwDs6stfG8xa9M7R
	 iAZvkRnphDZuhtcLDNLszlBKx2Sh8kJIIcA1pm5jLkUXp4BGMEWV0zMpCXZjftznkViRM
	 5pOdDyAEqK7wzf5NGmK3BmEXecrLOcPi9MYz08sUynfcu/HJu6MY4LPYc7V8BoSBShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhyWlpju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7D5606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 10:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhyWlpju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F101F00936;
	Mon,  7 Dec 2026 10:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640520;
	bh=YkFAk/jLbjqD9pCzctzTYTZqOOKSiA5vdqEw0wrzVZY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MhyWlpju7PYfqadDGaSEPD1caBvSKjKmpUxOVKfij5L+FM5XeCK7+vhfQQEEz0On+
	 w+f6RRmxs1p50x6Wqqd93hjLYWSUEo0/8mKIoQq9/lYlFrJ6+KzplDLqF9p2tMHqmS
	 ijtrjFY1ZpL4wHWH4DpTOUib3jskBV5O7yfxQlG6DbCbfPBaxCs8rW6T/RdOIjzjiP
	 FwQILegjla+4fbkmw3sK4l2C+1V6ybQydEvrAanTyH7Tm9UEf1nSf8kPXBVee/BStL
	 De7xyDY9CFpVSYt0+GU6ogSOGH930Cd+GZ2AGR8BNCM9ciJz1taUW3zQ3Qt7B/MaEh
	 Lhdrgnsc5R6QQ==
Message-ID: <809840a5-d99e-4103-9764-261ea560124b@kernel.org>
Date: Mon, 7 Dec 2026 11:48:36 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: pressure: hp206c: Fix NULL dereference in probe for
 ACPI devices
To: weidongw@illinois.edu, Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Leonard Crestez <cdleonard@gmail.com>, linux-iio@vger.kernel.org
References: <20261206-kbug-l2432-v1-1-03fb470bb687@illinois.edu>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261206-kbug-l2432-v1-1-03fb470bb687@illinois.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07-Dec-26 2:03, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> hp206c_probe() takes the IIO device name from the I2C id table entry
> returned by i2c_client_get_device_id(). An ACPI-enumerated client is
> named after the ACPI device, which matches no table entry, so the
> lookup returns NULL and probe oopses. Use the fixed name "hp206c"
> instead.
> 
> Found by a static analysis tool.
> 
> Fixes: fa4c9c93e93f ("hp206c: Initial support for reading sensor values")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/iio/pressure/hp206c.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---

Makes sense.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

