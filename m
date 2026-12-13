Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192370;
	b=WhqFxcEZwJVYQ4TjdJqTCwFXyIO1jN2ObksWxTavWX26fsYTTfGglMPXxQB9cuOSzGIa
	 rgCW3JzVxhxCrmHdOGjXT50pfD5AAhfnuUTPgrnbtPZqinvs4nfMicfUd3K+sqoK8/9i4
	 no72A6gifQ16xx2Dvg0ZRpC98u0nbNvpAsCziLEkbAMN7vobtgHjkhRrUiEkNd6OjNEgN
	 m21JyD6oV0gL4S/5P2k9BDGP3rKRGMyvGAdKNpc00QIG3GzzUY8b4r4DeCyXwrqCCxkLA
	 5yXH/RGZ/jukxFOXX6cVNK0uIuL26m+mVUeM6vcyct43QEdLSKRoRbFPBL+yWy0iHlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192370;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eGnlT3NSxJx4bbNP90aw0ACEiQ7Ubu2L4vZHdFrvKYM=;
	b=iKeJ8GloTnyoq6qC59+3yKAujEMlJWc3ZvHQ922UuIs1piaHGW7U0zDnQ+WKQL8vBPQU
	 2b5nFna48ILpZsDXjN7aSGZABjQB9zd7vC8SNNl/f2+Jb9HhqzcrBTsB7X/khCG6lxpPQ
	 XHpidAUtUrkI6EXaRFljGCH1Oo3+Oy6Pd9MGsjot8Gtvat0wQFK1+7mGOvdke3SUO/xGV
	 XSzyWCdttggeTrKSukmX0RJDiyYzxesaKCBRICu0w79+0i1O6CQdfRDyBk7go2X5B1qiY
	 NEcue4XRPh2PizUOELS6m7UzPLXv9EpH5gU2MVPc11fMQjfIDQygIl/kpJuAY8uz6JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfsoySzH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3306606A31D;
	Sun, 13 Dec 2026 20:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfsoySzH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270161F00936;
	Sun, 13 Dec 2026 20:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192369;
	bh=eGnlT3NSxJx4bbNP90aw0ACEiQ7Ubu2L4vZHdFrvKYM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jfsoySzHlTJ46Wh0Odln/yZpNYSaHrwm9oSdp2SD54fmTdgUrqHoDcITvudy3FNmE
	 5bk3WAnMz1ptp0P2oSqBYUqV/GBe5aG74FMExPPFthPhrsGhRxoazOzIcU+ZnIs41R
	 lMCRACYT7IKNWcjOejpL4eAvZ5zTR6gnQdoItL5uDT5523PUDpd+c4IDss4qGyvWV/
	 EZN0FDb/hiJiJAdyxqbXEP2ESeKKFIiyVrDh85ZTtilpfkbTl/lQSnLTX4P1dAtmL1
	 lxVFRFldjTLvreXAEHl22kwkdlzZ5XUeeaPY64gdUv0tBN0ERAcfzgdUVcM0ntq47k
	 6ZmwldVfvf9DQ==
Date: Sun, 13 Dec 2026 20:04:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jaakko Koivisto <jmatko@utu.fi>
Cc: Andreas Klinger <ak@it-klinger.de>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 0/6] iio: chemical: sgp40: add functions for serial
 number readback, self-test, and heater control
Message-ID: <20261213200456.69f78940@jic23-hlaptop>
In-Reply-To: <20261210133756.1122466-1-jmatko@utu.fi>
References: <20261210133756.1122466-1-jmatko@utu.fi>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Thu, 10 Dec 2026 15:37:50 +0200
Jaakko Koivisto <jmatko@utu.fi> wrote:

> Add commands for getting the Sensirion SGP40 VOC-sensor
> serial number, controlling the device's internal heater,
> and running the device self-test.

> 
> Replace the manual mutex_lock()/mutex_unlock() with guard()().
> Simplifies the locking patterns, making it easier to add new mutex-guarded
> variable 'heater_enabled' in patch 6. Extends the lock to cover i2c
> communications with the device.
> 
> Include missing header files as per include what you use principle.
> 
> Fixes issue with converting all i2c errors to EIO in
> sgp40_measure_resistance_raw(). Included in the patchset as it was found
> due to reviewer flagging the same issue in the v1 patches.
> 
> Changes in v3:
> - Included missing header files. Separate patch was added for header
>   files missing from the original driver, and headers missing from
>   patches 3,4, and 6 added into respective patches.
> 
> - Added Reviewed-by tag from v2 review to patch 1.
> 
> - Use local dev variable instead of data->dev in sgp40_get_serial_number(),
>   sgp40_turn_heater_off(), and sgp40_execute_self_test().
> 
> - Use reverse christmas tree order for local variable definitions.
> 
> - Changed back to use dev_err() instead of dev_err_probe() in functions
>   which are not called from sgp40_probe().
> 
> - Use scoped_guard() instead of guard()() in sgp40_calc_voc().
> 
> - Added blank lines around guard()() statements.
> 
> - Fixed missing newline in sgp40_turn_heater_off().
> 
> - Replaced unnecessary sysfs_emit_at(buf, 0, ...) with sysfs_emit(), and
>   'if (ret < 0)' with 'if (ret)' in serialnumber_show().
> 
> - Split several long lines (checkpatch warning lines over 100 chars).
> 
> - Link to v2: https://lore.kernel.org/linux-iio/20261102091258.247402-1-jmatko@utu.fi/
> - Link to v1: https://lore.kernel.org/linux-iio/20260918134019.1101308-1-jmatko@utu.fi/
> 
> Jaakko Koivisto (6):
>   iio: chemical: sgp40: Do not convert I2C errors to EIO
>   iio: chemical: sgp40: Add missing header files
>   iio: chemical: sgp40: Replace manual locking with guard()
>   iio: chemical: sgp40: Implement get_serial_number-command
>   iio: chemical: sgp40: Implement execute_self_test-command
>   iio: chemical: sgp40: Implement turn_heater_off-command
> 
>  drivers/iio/chemical/sgp40.c | 270 +++++++++++++++++++++++++++++++----
>  1 file changed, 245 insertions(+), 25 deletions(-)
> 

