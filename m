Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644562;
	b=nBTzJGg2jb6xxh+qvQOr0cmUTMOoMwtCXZSVDlgqGTu5tjlpIupoVdGi0ETAMtb1MxjO
	 xaZrnH+PKg1YQqx/sHuUmHGPk2WdNMlaWsWL6zNn0AnIsuxNjpsCvh6AilEh1lEXdGHbm
	 n7Km+XAH0joKn7P0MOw6uXDd7gCELJXPw0Qkx6fbjzN4Xe+anVchydpqifLK5Qg8g26mT
	 5V9ROIWRg3R84rqI8iS5NaVh9CFSdohDsMDZkVwNkXzCfLzU40MMKVJbfSN8G1+RGGz1x
	 qmd4d/pib4wJlzlmdcRXzY6S25Glyg547yGAvpRo+VVZpr0ih1pB1T6aox0Y7rpGWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644562;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ncikfGLUmBRu9Dr1OjdOiLnoTcZLNd3bZUN2U/T4/tw=;
	b=0L/fETl+1UFTNU0KFCuUXYHkMrOF917Mk5soddJdr7wBFwPVrvtxE0hTtIjKIZ8Jm+i9
	 GJO3t+IcjVXKizKsz/ZFaXx0kohENZvoPRMI9xZ6vojoQK+IqN1Okuug690treQy2/SCm
	 mz/yv2rh2kJT6VH5KdQc5NyWdMjup7pvAMukCAZTrYu8l9pZTwAcDbNt1iQf076XPY5hI
	 ZcGMiZuFqwOmf0UL9l9bPfzoXgS1uVVkIoIuIbb8ixpgYVKlWqySzwbRHPg6WCBflF1KW
	 8h/rBgt9hA5DYClXSoBlfCidAHBgS53i/W5bHytFCeit6WHOiPzMqFtjvcn6fJV4JOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZ1p5gJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDC6606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 15:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZ1p5gJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453D01F000DA;
	Wed, 30 Dec 2026 15:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644562;
	bh=ncikfGLUmBRu9Dr1OjdOiLnoTcZLNd3bZUN2U/T4/tw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cZ1p5gJLYFy+8v+bWCP4WS9meuZe3xYVWgPwUjbBFLHmK02J8gigNDnrIcX3qls9k
	 1hPsAoa+amGxKm62cGX2YCaDIa1bbEjd8kT4BWLFZoSz5R31jYY2Ww5AoHeOdhz6FK
	 StOelVJYmLraMz2Si6D+T/sZt9GPcFsX1xU0Zm5K+rpXpOT5ynhtXzq0EzjfhcTMLe
	 lw7T4KzsZ/nj7Fi3HzuNRG7iHQV+r5+vOt0veb6rPOJmTMmf+Zi0bIggymHshXKSSJ
	 lTWWk8ivxXGeq8mXcomvZNO1N+IfPqO9b7yWDfJU+V/xucekbw7r1WkJdVnvi7uvRv
	 e+anaGWTMdFWA==
Message-ID: <b5fb1fe4-75a0-4714-ad39-0e4006e954c8@kernel.org>
Date: Wed, 30 Dec 2026 16:29:17 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v8] iio: light: apds9960: Use modern guard wrappers for
 locking
To: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>, jic23@kernel.org
Cc: andy@kernel.org, dlechner@baylibre.com, linux-iio@vger.kernel.org,
 nuno.sa@analog.com
References: <20261229223230.1649892-1-Pavel.Ponomariov@de.bosch.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261229223230.1649892-1-Pavel.Ponomariov@de.bosch.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29-Dec-26 23:32, Ponomariov Pavel wrote:
> Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> macro. This simplifies the execution pathways, makes
> the code cleaner, and prevents potential resource leaks by ensuring locks
> are automatically released when exiting the scope.
> 
> Signed-off-by: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>
> ---

Looks fine now.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts
