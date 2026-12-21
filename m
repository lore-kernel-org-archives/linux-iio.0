Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851377;
	b=Na5JGAfXToX5ErGLWzZtWpJ+OOpNe2BBA49TIfEBKurmkK+GNHXlCjGUYstFZLFwFzGV
	 cgl1XiOo6qpD0ROEFpltgl1lymmyToZv8rBjtnGjwU1FNtLrnZ2KHHpNGTCXO5QMEhGkw
	 cqrttelJUGncLDp87YmTMBVR2tV9yJIqM8lqHhJoRGM7B3i48C1xpvKh19q+Cv8vBNLA8
	 GZbaZzwk1zMQmtFHIEcOVRm7SfYXRpeY7IDFZFxRXBISQUkznLsUmNLIZiT1yW7AJRORc
	 RL2jwC30QfC7wP9hX2SKbPqmF+Nzwo6MPhx7Zpc4f0yCZYtd2eA6HZbtJkRUxTyV+UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851377;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sqLcj+bGrMSIbe4ZIo/Bqx+o9WIwdmt6VnHNT4pwoOQ=;
	b=IzO3pTV4YCzY2N9vLEffvmrzS0mzOr6l+0lJ5GOd4F2lhyg5gMKCsPh+DBA5GZ6n9Lv+
	 j3kuAf4JKeGKoiGfIh/DNRz6aISdrUmniH0CR5wry8G9Tmi94pOdZ3/IORsxzBg/PDoZg
	 4PmgTW5jNiqq0Lcx/ayTiDcqGV/hXjKuy8uj4b54toJ5lE7mBoMOoxpag8XGhvGWqwfIq
	 tGorY6q8NzqSTFfTywN9PMuZlCfDZtXBT4CmMtRYr50LoHXjDznNtfjIyAAnjOc0H+sFd
	 LP/fBdlFJarxWygE+ab3uT3HWSnMqBQpuDIhGSPf8ywz9dFMWaZyGRIojQFdFtYVO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaEoIave;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52D6606A31A;
	Mon, 21 Dec 2026 11:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaEoIave
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F08361F000DA;
	Mon, 21 Dec 2026 11:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851377;
	bh=sqLcj+bGrMSIbe4ZIo/Bqx+o9WIwdmt6VnHNT4pwoOQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VaEoIaveM/UF6An6G9hRFgy1pNHohkTzZdCGf673x0aOLZoWCAw3PP7aT6QwTTwhs
	 cVvilnYP80V7nD/OitIRTFbEf74Qbe5lfbyvW9x3yx/HOcDFUHFAXw+vv6ry9a53Hk
	 TFm34Nd4To84ghJ6v5NImCM3yqS4f9Tl9DPsURmgwqNROCazdFW3vXdSsPDHEYmG31
	 F9DdGYhDTmzFHD7vZUIHpKfySE2jhQF47OzC8Jk9b6S28w2xKe6rKJIc7i3EQAaMjY
	 83sLgGz2QkgrV9WewxNDHF5OUMblFW1jWY9MkzlDI8UUDraeWPf+3YQgvpGYDelUZT
	 QC7IahhoPDysg==
Message-ID: <ee324c0e-d7fd-4c0d-9d9d-8bcc7a5fb01b@kernel.org>
Date: Mon, 21 Dec 2026 12:09:33 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: light: cm32181: reject invalid calibscale values
To: Vineet Thakran <vineet789thakran@gmail.com>, jic23@kernel.org
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, ktsai@capellamicro.com, stable@vger.kernel.org
References: <20261213105224.237106-1-vineet789thakran@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261213105224.237106-1-vineet789thakran@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 13-Dec-26 11:52, Vineet Thakran wrote:
> @@ -374,6 +374,10 @@ static int cm32181_write_raw(struct iio_dev *indio_dev,
>  
>  	switch (mask) {
>  	case IIO_CHAN_INFO_CALIBSCALE:
> +		if (val2 != 0)
> +			return -EINVAL;
> +		if (val < 0 || val == 0)

What about val <= 0?

-- 
Kind regards,
Joshua Crofts

