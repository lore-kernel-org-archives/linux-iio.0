Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808239;
	b=NeATXEJCs5rTHNyZFiDOsxzNjyhuT5ZMbqy8OattoAeWU95Nvvw2rRNFSNI9/TKUGXwp
	 HPvI+vbLF5yrOGcDG4rY0rZo4Mnx06CklNsC0R4mdPcyN9UW41vsM24fx1AhaYIME7r1m
	 CrENQiakG1cu7geJlfzPVhiz1KKB+XSfylRWvZ5PfJN07j5GyzKwdVh2yc1aCthvUhMuR
	 8L6V4BX35BtXPC6Q5wdhAOHCotJ7e3/+LbrI/x1PW9917GBUNQ0/wHoHVzSJZQk5Rk+fG
	 d9sgKdEfqG03aunVaQ+Gyw4eE6hr3FMPphkQfgLNm3owDIizHA6V0Vnlc0GxPGoyQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808239;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RYk5WkOOKXx8jiiZzgSIhKlo04hGyGt/1ihlfhHGUpU=;
	b=n5j2liVZbzqcl3E4lAJRMBWvPPxjxK2mgraOBKqTzZC2gjHfQZee3Ziyphw820ojuu8s
	 AA5LMjYV4giq66dr6TkcDB5ef3qklUtPmUbVypRfaUyB52KlIlNDw+b1kfvo1v6OoyWFY
	 YqTh0ADwMnZSBdCYK+aERCNHKLtmLMFnYjwxnWZHjz/FE8sbrdv+YVJ5mqiCCkREJ53hz
	 fu5xeuqeGyGqeu3+YWBnQVsrEg0ZHRbLgQByuAA1SnjmLf80plms9KYTbDr6sLj88xHns
	 7KeXoBy13MFxXQPfeEN4upQjEHcbJ58H4IFSCqyp5zwsOJ7uQ6R1Rxr1zzU9v7S4X1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NBEBkgZp;
	arc=none smtp.remote-ip=95.215.58.185
Received: from mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF5C606A339
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 09:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF5C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NBEBkgZp
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jxRKMAWuHb62sMEty44jM3GE58NXKkqqO8DPDrCOWKI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808236; v=1; x=1797413036;
 b=NBEBkgZpKAgwN8CgFeyzob3qSAuLslvKIstx4o+CqCAmd20ccYEzK5Ik95s5jfNxntLl3NPD
 U4tKxFKi2twt9L9hjSFHI8xB6Cp08JGwg1NajJy26iaL6yj51YwlsW/Bz8KaAUk+vOLHOUZM3TK
 R4yyTFvw29IIxp5VgYrTR1bE=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 63ddcdd83f3cacdb;
	Wed, 09 Dec 2026 09:23:55 +0000
X-Mizu-Trace-ID: 63ddcdd83f3cacdb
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
To: Siratul Islam <siratul.islam@linux.dev>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
In-Reply-To: <179680553128.4554.1707774328083349081.b4-review@b4>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
 <20261209-max5481-cleanups-v1-2-c9a76d882c65@gmail.com>
 <179680553128.4554.1707774328083349081.b4-review@b4>
Date: Wed, 09 Dec 2026 15:23:40 +0600
Message-Id: <179680822012.15139.8133843587325743721.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796808229; l=1364;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=jxRKMAWuHb62sMEty44jM3GE58NXKkqqO8DPDrCOWKI=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QDgKnhVecDPz+ItmmXEjp0CpAYCseVTjg6izzhPzmeXZyBXoVCjn/OJKOmJKd+MauruWf26gnoV
 FPshE2f+2mwk=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

On 2026-12-09 14:38:51+06:00, Siratul Islam wrote:
> > When instantiated purely via firmware nodes (such as ACPI PRP0001)
> > without matching spi_device_id, spi_get_device_id() may return NULL,
> > leading to a NULL pointer dereference when accessing id->driver_data or
> > id->name.
> > 
> > Use spi_get_device_match_data() to look up the variant configuration
> > and fall back to dev_name(&spi->dev) if id is NULL.
> > 
> > Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> >
> > diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
> > index 4bbb7a9c1347..33d17d3552e3 100644
> > --- a/drivers/iio/potentiometer/max5481.c
> > +++ b/drivers/iio/potentiometer/max5481.c
> > @@ -153,11 +153,11 @@ static int max5481_probe(struct spi_device *spi)
> >  	if (ret)
> >  		return ret;
> >  
> > -	data->cfg = device_get_match_data(&spi->dev);
> > +	data->cfg = spi_get_device_match_data(spi);
> >  	if (!data->cfg)
> > -		data->cfg = &max5481_cfg[id->driver_data];
> 
> Why remove this fallback?

I looked into the impl of "spi_get_device_match_data" and apparently
it's returning "id->driver_data" as a pointer as fallback. So if you
wanted to depend on this fallback, it will break, as you are just
returning the index instead of the value of max5481_cfg[] at the given
index.

