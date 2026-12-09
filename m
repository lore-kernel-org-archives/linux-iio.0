Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805548;
	b=b9VAqH9Eh+qweUZgwZSUB72UpDKooR58hljAmey6JLsFGSO5ylsfv1G4V6COA5yb0gxf
	 Bz/PKZSjO6Y35gc7Ktv3kBjeyHjymWV0tGos5kxJODoHRxiOJSD8RZDlWLkZAD1tlcFY3
	 wZJmTpLVT9sQ40gqrats+LxH21MAIUi1x7peoZOTBYMAUksePaInIqiU7CEf8oribyQmL
	 sWicCCI1IKb7XNVa82TpvK8HJDr37bb5VdL1hmscs83lsHa/BCBMVm/EIk9ujFmYK3fui
	 W6QqpH9KI92vFaqOYLC5NJHfYfixFzghdFwDWNIeIeXAF8yya9FvjMH3CGCgNUOVqRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805548;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZYpgwBEx90KlbCLdNZpK1WuFx2EsFbXCyrMMdKvVtvs=;
	b=uUrD8D0B79xzdmqSKuxeh6RVi0oOeMA9xPlIlbrXRBVWm6kvqH8tg/Uk1adnIU/y4j6J
	 6Dpuj0VH+38bASixBjbV/OS8R1uHJHxIQqCnJmEh0ko026rJ9wopx1VsGNHD3ER3/+GcA
	 u5JbjaSX7VHZ6596sC0gPFw5w9eSM38l4BgXkPCzqDlSsia3K/wt4nQ7IVg4BayW2b076
	 C8rsw1nbuV7gnRlWMgU06tYu7/Kuok34kB8ij8TbzpVwJ2teqvFeX+fsXm3ULlWWj0h39
	 tXU0rH6jBY2ah+CJFVplvAZsCvvJo3o4xgeKdTM/nQ3DbFLsHI9bkXPsuXj0TB1pENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TRbtVyJ+;
	arc=none smtp.remote-ip=95.215.58.144
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94A8606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 08:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TRbtVyJ+
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ySitL2BEMReq2G9V5PZoBKqK8m/NIe2HzCyctwe/z1E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796805545; v=1; x=1797410345;
 b=TRbtVyJ+18pbx365STdKw7Hee4wtpugsTIdRwwVO/H/aGEUxn3cYns/0vlwzhFLLg281r/UB
 ZJthIA9AHd8iQhVTv8SweD3ym77EB04RqorFiz93dEWNGe5fEvMfeXefqkZk0Swd4bcXUFaBJwi
 OvTTD7OP9tjScGLXGlQ7/NkY=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 909c80cb3a7330b3;
	Wed, 09 Dec 2026 08:39:05 +0000
X-Mizu-Trace-ID: 909c80cb3a7330b3
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 2/3] iio: potentiometer: max5481: Use
 spi_get_device_match_data() and guard id
From: Siratul Islam <siratul.islam@linux.dev>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
In-Reply-To: <20261209-max5481-cleanups-v1-2-c9a76d882c65@gmail.com>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
 <20261209-max5481-cleanups-v1-2-c9a76d882c65@gmail.com>
Date: Wed, 09 Dec 2026 14:38:51 +0600
Message-Id: <179680553128.4554.1707774328083349081.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796805537; l=1021;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=ySitL2BEMReq2G9V5PZoBKqK8m/NIe2HzCyctwe/z1E=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QPrhGNYAxr6BxBlfgfFnogUfLEaKe4jO6lwpEf6oLM10N/r7TtPfIxLIGDtxyVabUVPOujKUKQ8
 Krk2SDR2WTQ0=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> When instantiated purely via firmware nodes (such as ACPI PRP0001)
> without matching spi_device_id, spi_get_device_id() may return NULL,
> leading to a NULL pointer dereference when accessing id->driver_data or
> id->name.
> 
> Use spi_get_device_match_data() to look up the variant configuration
> and fall back to dev_name(&spi->dev) if id is NULL.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
>
> diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
> index 4bbb7a9c1347..33d17d3552e3 100644
> --- a/drivers/iio/potentiometer/max5481.c
> +++ b/drivers/iio/potentiometer/max5481.c
> @@ -153,11 +153,11 @@ static int max5481_probe(struct spi_device *spi)
>  	if (ret)
>  		return ret;
>  
> -	data->cfg = device_get_match_data(&spi->dev);
> +	data->cfg = spi_get_device_match_data(spi);
>  	if (!data->cfg)
> -		data->cfg = &max5481_cfg[id->driver_data];
Why remove this fallback?

-- 
Siratul Islam <siratul.islam@linux.dev>
