Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898566;
	b=jWQaDy3NV3VDwtz/7R4GAsgsmiSjMzOZfX/BaMBuPg5xSSERACKqDMtOwhcqDiGos0iD
	 0cGYC1KOyhDLJWNSjFKw0lTlvD+ZGrUw2nsZHpEzyYX6I4+qv0x6UuEAwgdTUDOlWlvyS
	 sE6A4e+8uDea0kigBrvqjJoBrgUdtYkBMRvX/Js/wjpM6drFszgkeJ+o0klTClwby4VFM
	 GjAu2dlL1ZNJ1z4xr+R8UznDoli3Yt3vhNOTs79YAvhj8yNfDx6eis88DUxxy0YS2/CMT
	 zDOL94YfHwGLYkdPt96Hz6nmaoTdAEAT7qB8sC1t2l1vhIY3MweMfwhVwh/TZMtAHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898566;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oHzyMYJ5TX72FkNDqwlUQzvau524NA1rRwpHurL2Fkw=;
	b=WmYtFpEm0eNqvbMl0dPBd1RmGb/QGr31vGYZjgvYb08oRjRcBZSsb7XeZqa2oMMp//+b
	 iIzq85FwMdKyjyuuQOFlE/bF1USMgW2Ssxqso6R/Hhs6LGD1vNVodaOmEjdSQIkyDY7Mm
	 7+wCGRUtjGG35VzSv2ZJjT0OsLX+bl83W9Tp00+5QQ3yTbNxTddKPJABy3eaq0JUS7HU0
	 xiXMnxNTid3EI6wWoU1OZHwDoy+IYV0sVUqM5/h85jTm3/Rvq2Ud47HVGnl8ryLx2R7dY
	 tulqMWigCl6SUsoC1k3q+Sma38NB7aeO7RI9dN0nGCf+XE3Y4LrO7k2HpaRW1ZVkpKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhtvPijm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4842C606A683;
	Sat,  2 Jan 2027 14:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhtvPijm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA9B1F000C4;
	Sat,  2 Jan 2027 14:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798898565;
	bh=oHzyMYJ5TX72FkNDqwlUQzvau524NA1rRwpHurL2Fkw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hhtvPijmenShFkQP19NxBqJd5Z2bxrPZ7NacCvua0NbTvbv+7b/FTn+M12JFu/s2h
	 0zPLUxt//+UKWLSaq7iSZclHoZ83l7CJqX7WS2vNRllQ2+7lNHhADc0tCYSDSFKyRL
	 uvN3mSL1PPtWQp5gqn/W3eS4Z6/AtmZ6H3jNLcljrXKBE4WmL3x5FrRScxNEZqv6n/
	 Ezpt1qLaQfNAyyw1ubnbYElDBJwFVQ7IzPmAX4aE5u9+EPsQnPdwVaXDZLnRC+mjvn
	 fhiCAoJ+Pu+bNvejseygUiZcOirYVGKjZ4hdCap7nYFeDAV0nXyPFWwkoi4mfdS39n
	 ptuTw84wX/Fcw==
Date: Sat, 2 Jan 2027 14:02:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iio: accel: kionix-kx022a: disable IRQ outside
 data->mutex in kx022a_fifo_flush()
Message-ID: <20270102140238.682298ed@jic23-hlaptop>
In-Reply-To: <179879478467.8468.2534703483257677229@whu.edu.cn>
References: <179879478467.8468.2534703483257677229@whu.edu.cn>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Fri, 01 Jan 2027 17:13:04 +0800
Keqin Zhang <2024302183046@whu.edu.cn> wrote:

> kx022a_fifo_flush() acquires data->mutex and calls
> __kx022a_fifo_flush(..., false), which calls disable_irq(data->irq)
> while still holding data->mutex.  Meanwhile, the threaded IRQ handler
> kx022a_irq_thread_handler() acquires data->mutex at entry.  If the IRQ
> thread is running concurrently with a userspace FIFO flush,
> disable_irq() waits for kx022a_irq_thread_handler() to finish while the
> IRQ thread blocks on data->mutex, causing a deadlock.
> 
> Return early in kx022a_fifo_flush() when the device is in
> INDIO_BUFFER_TRIGGERED mode (where the hardware FIFO is not in use,
> matching kx022a_buffer_postenable() and kx022a_buffer_predisable()),
> and move disable_irq(data->irq) before mutex_lock(&data->mutex) and
> enable_irq(data->irq) after mutex_unlock(&data->mutex).  This preserves
> synchronization with hardirq timestamp updates while avoiding the
> deadlock and avoiding unnecessary IRQ disable during normal data-ready
> triggered operation.
> 
> Found by code inspection and compile-tested only (no Kionix KX022A
> hardware available).
> 
> Fixes: 7c1d1677b322 ("iio: accel: Support Kionix/ROHM KX022A accelerometer")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
Applied to the fixes-togreg branch of iio.git.
I'll be rebasing that next week on rc1. Any feedback therefore still
easy to incorporate!

Thanks,

Jonathan
