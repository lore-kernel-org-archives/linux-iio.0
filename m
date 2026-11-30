Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030056;
	b=TW9NiK2z8SWsWlUcbNEsMVEvMZ+FU6J6F//J1cjRgS5nO9BKWk6yqs0z3S8HYzUuRHaa
	 c4VcqL6QqYhUi33LBJ3bL4jlBPgfzX2mpRad/awQyRFFELTv7HtvZ5/+OzZVFY6EokVZi
	 5+Dnr9OQhyOkya56/XGkqPyPkE1FMiRcGjTaSqA1qyNP2DtYzJcncGAm20b1StqBBQjdf
	 Q2k6y8DN/d62SYWR7soS0Mrih5XOBilMt1/hDBcPdTJZ22d4UPgzq41+dT32WAyVgpGcY
	 U4YWKJBccXEzJfqaMNIGRLdCyCKyisAAfXGpqKdm6RkRzRvU4EbEQQkfIeY9txJNr6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030056;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HxPQxKxpzxRdYpPlf4rdIZ25l9xC2cvkGacrhMbSzCk=;
	b=LojdZSB7HmvkSN+LV12w5XMn0MT7WAMpQ+O2fkcgdhr/pKyXhpu0iYOSj64cXAKaEMpf
	 FDwMELai8hzClTJvfM/w+IGLL3raECvAo7/m2R3zJsDd1WRakYLNtQNOk4fZkppJbgwPJ
	 fyxF+OyZIb659RJICZEY+B5Qw9lhMPV4IGcKYNFY7z5bxw0ngJ4eazv1iQFbgk5X1jyZd
	 fV09crmQusnpKFOLOdif2qWDCoz1wej1bWUyqiJIkoBwe+1As+Eke6C/fl7unv7GdmkSj
	 G3a1ErX24ZPJfa2ON9PL1/1lDTZwHysnpEXN5pen+AdfaFbGK72b79YWdEO/Yhxf86Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bviEwH+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96907606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 09:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bviEwH+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6B41F000C1;
	Mon, 30 Nov 2026 09:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796030056;
	bh=HxPQxKxpzxRdYpPlf4rdIZ25l9xC2cvkGacrhMbSzCk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bviEwH+346z18dA+9i4LqvgY720vTS7Tkc6ZEHEyMzNcV+5CxFLrBMpxMCFSLwOj6
	 Lgmk5EIGACJHbEO7lgoExA+0xH+wWuL7Y77E6ASdZvIRBG8Kv0KFXTBfYHAJAaNJq7
	 m5dNMMiVQyP1voZNOvBA9pznrY8KtkQt6vcCLwAC4g38ihgIVmBsRLzhatmKF5ufUZ
	 zW4nsr8V0IqapOQxKj6tLd2lXSuEig3buh6+F8yjr+W2HODc/nDCfgS0flPGSuRlJH
	 gA0oV6/sTw78YE6J1jH/sgNIymumO6jKH636DpR3M15QrWg74b3u0PvjwjQ9nXVpCE
	 cc4dclieVBI9w==
Message-ID: <a1f2f1b2-fe7d-4531-836b-02c7f26c59ed@kernel.org>
Date: Mon, 30 Nov 2026 10:14:15 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 3/3] iio: adc: twl6030-gpadc: delete redundant
 dev_err() messages in probe
To: Wanhui Fu <fuwh1120@163.com>, jic23@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, bhelgaas@google.com,
 giorgitchankvetadze1997@gmail.com, o-takashi@sakamocchi.jp,
 kees+treewide@kernel.org, u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org
References: <20261130030359.2144888-1-fuwh1120@163.com>
 <20261130030359.2144888-4-fuwh1120@163.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261130030359.2144888-4-fuwh1120@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Nov-26 4:03, Wanhui Fu wrote:
> twl_i2c_write() already logs error messages on I2C transfer
> failures, so remove redundant dev_err() to simplify the probe
> function.

Wrap the commit message to ~75 characters per line.

> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

