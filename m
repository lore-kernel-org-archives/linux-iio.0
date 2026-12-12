Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040806;
	b=yTe2bm1cTmKo4zLFsZ8WtmYnGn6TeeO/xyanAuHnNHpxp4dcZ4ZwUpsF/nNQDziUyozY
	 gToFKzx2eAZ04DrgDOC5p/2Fmuly5+4ya6cBmPTLuoZGnNO5/yAx0dAXwxkahaHPxTMgA
	 CYQF49Lnju44yzOGpF9oZHfO9i0XbFO0mhZtoIYkWCpDJTb0quU2IVl0Z2tca2xMmGJnp
	 IwAsrq9pkM27Ct3wLEyACUJnLPk1D+DD37rW/zuTq51KrclFLcZG5nPYE/Zw0ZWrXa6Kn
	 G8oJJp6JWyn5lWXv32hfAMqZilHJNTnqt/Bg16KiJAWtN7QDa2PeO/qZspOa1LKwEkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040806;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jptyNfaFu8zaNZ/CgSVE+2k5WnrVOMxy2S7nvYw03zU=;
	b=JBBRr2ECZmeAh0To13XM4YvWUYJlURhdNlL1bTU/nPY5mzTpmXT4bs6qkK6nWWx2WRpQ
	 ewT0X6XrrTb5fr73w6BOpy+BoWnye45jNefZfoKBrLMoIOnL7ueNpMVdJcI/VZ1MxDdDK
	 F2nNTfdOHHIBbiUCOOQcpsXZT3pTZmHayzyLJ5AeWppSPMiZ2KsZQ0cCqU3cJk1d/UKyw
	 2tIo1mMrF3BcBJh/BcCqLCBvbMLl7WbjWhSAJzQUQh27s+MDsDXqYIILspYhAcNbWS03N
	 uOIVnOsel7i1LPKliG+PYVdPzL+GCeSdvylZCJ2Y9oT/xfwMCNgNuck7CrdNtXp7Cmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E11Cx2DX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA0A606A32D;
	Sat, 12 Dec 2026 02:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E11Cx2DX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 437721F00936;
	Sat, 12 Dec 2026 02:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040806;
	bh=jptyNfaFu8zaNZ/CgSVE+2k5WnrVOMxy2S7nvYw03zU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E11Cx2DXbd1RYz1qkIwa9v4XuJQC9AQzSjEXE243g+i9SNQAxRXfNAWHUJwHM6Ttt
	 Bs7ErHtKTuxx5tS+1W7JlU3HzyU3XxfP0FTGjuMZ1StSdtOGdPCQ81HLW1qpZYnB5q
	 eEn3MrjIAQ3K/U7vFynF5mdU0tLGq71Wm74SzJTtqVE5lUSsxW20aY63FBmpcacCss
	 YU4PP4KwPQE8coVADx63cuSZaB1zJaEYcxp6qE29f1Dqlq2Gaxzo7msBjMJaSV27qU
	 rzb04wyaL66/YLciGk6dZFTXUC/QGwOOLmcxsLqeFWtk8aXzxhUgqjdTGI95OSKZ83
	 auNB5A3CWPHfQ==
Date: Sat, 12 Dec 2026 01:59:57 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Srinivas
 Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 05/12] iio: accel: kxcjk-1013: Request IRQ after trigger
 setup and free before teardown
Message-ID: <20261212015957.6fd4efeb@jic23-hlaptop>
In-Reply-To: <20261211153035.4095032-6-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
	<20261211153035.4095032-6-lee@kernel.org>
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

On Fri, 11 Dec 2026 15:29:19 +0000
Lee Jones <lee@kernel.org> wrote:

> kxcjk1013_probe() requests the threaded IRQ before allocating and
> registering data->dready_trig and data->motion_trig, and
> kxcjk1013_remove() unregisters both triggers before devres frees the
> IRQ.  An interrupt arriving during probe or removal can invoke
> kxcjk1013_data_rdy_trig_poll() with NULL or unregistered triggers.

Why is that a problem?  There is no way to actually get to
the triggers as they are gated on data->dready_trigger_on/motion_trigger_on.

Removal flow always disabled triggers as part of the unwind of
the iio_device_registration.

So unless I'm missing something, false positive.

> 
> Move devm_request_threaded_irq() after both iio_trigger_register()
> calls and call devm_free_irq() before unregistering the triggers on
> both probe unwind and removal.

The devm_free_irq() rings alarm bells as indicates that ordering
is still bad.  This a nasty mix of devm and non devm and now
you've move the interrupt you have to play games to paper over the
ordering mess
	
Do we need the triggers registered, or just allocated to avoid a crash.



> 
> Fixes: b4b491c0832e ("iio: accel: kxcjk-1013: Support thresholds")
> Closes: https://sashiko.dev/#/bug/linux-87db300a-618a-4162-8977-4f5113b7a342
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/iio/accel/kxcjk-1013.c | 26 ++++++++++++++++----------
>  1 file changed, 16 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/iio/accel/kxcjk-1013.c b/drivers/iio/accel/kxcjk-1013.c
> index 0f49f5a2bd78..e6eeabc7f99b 100644
> --- a/drivers/iio/accel/kxcjk-1013.c
> +++ b/drivers/iio/accel/kxcjk-1013.c
> @@ -1455,15 +1455,6 @@ static int kxcjk1013_probe(struct i2c_client *client)
>  	indio_dev->info = &kxcjk1013_iio_info;
>  
>  	if (client->irq > 0 && data->info->acpi_type != ACPI_SMO8500) {
> -		ret = devm_request_threaded_irq(&client->dev, client->irq,
> -						kxcjk1013_data_rdy_trig_poll,
> -						kxcjk1013_event_handler,
> -						IRQF_TRIGGER_RISING,
> -						"kxcjk1013_event",
> -						indio_dev);
> -		if (ret)
> -			goto err_poweroff;
> -
>  		data->dready_trig = devm_iio_trigger_alloc(&client->dev,
>  							   "%s-dev%d",
>  							   indio_dev->name,
> @@ -1497,6 +1488,15 @@ static int kxcjk1013_probe(struct i2c_client *client)
>  			data->motion_trig = NULL;
>  			goto err_trigger_unregister;
>  		}
> +
> +		ret = devm_request_threaded_irq(&client->dev, client->irq,
> +						kxcjk1013_data_rdy_trig_poll,
> +						kxcjk1013_event_handler,
> +						IRQF_TRIGGER_RISING,
> +						"kxcjk1013_event",
> +						indio_dev);
> +		if (ret)
> +			goto err_trigger_unregister;
>  	}
>  
>  	ret = iio_triggered_buffer_setup(indio_dev,
> @@ -1505,7 +1505,7 @@ static int kxcjk1013_probe(struct i2c_client *client)
>  					 &kxcjk1013_buffer_setup_ops);
>  	if (ret < 0) {
>  		dev_err(&client->dev, "iio triggered buffer setup failed\n");
> -		goto err_trigger_unregister;
> +		goto err_irq_free;
>  	}
>  
>  	ret = pm_runtime_set_active(&client->dev);
> @@ -1529,6 +1529,9 @@ static int kxcjk1013_probe(struct i2c_client *client)
>  	pm_runtime_disable(&client->dev);
>  err_buffer_cleanup:
>  	iio_triggered_buffer_cleanup(indio_dev);
> +err_irq_free:
> +	if (client->irq > 0 && data->info->acpi_type != ACPI_SMO8500)
> +		devm_free_irq(&client->dev, client->irq, indio_dev);
>  err_trigger_unregister:
>  	if (data->dready_trig)
>  		iio_trigger_unregister(data->dready_trig);
> @@ -1550,6 +1553,9 @@ static void kxcjk1013_remove(struct i2c_client *client)
>  	pm_runtime_disable(&client->dev);
>  	pm_runtime_set_suspended(&client->dev);
>  
> +	if (client->irq > 0 && data->info->acpi_type != ACPI_SMO8500)
> +		devm_free_irq(&client->dev, client->irq, indio_dev);
> +
>  	iio_triggered_buffer_cleanup(indio_dev);
>  	if (data->dready_trig) {
>  		iio_trigger_unregister(data->dready_trig);

