Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895847;
	b=Gwmyr/c8Uh4vSSQVAFYgIgW3hj+AepLScikd9stke/rk+Zn0IWrXreriTgLTLQPmjA8V
	 MBLGaAKRGoMcNISrSVWHmaHCatqXKp+RTJF2oYeS2qKsoXIjojSlZKs9G/NXAZbkOxyis
	 XIk5oJiM1vEP3uaEZbuqmwzQmMFUvjsLsl1kEZO5gBQryqSnnrTMMqc0m1K/wz4aGlxIx
	 o9JvGSvTvzBY7ityur2c7GNKzbFRPjQZP1x5GDtfyNtlcxU+I9ZIr5+eGcDi1XfEJO3WY
	 1H3+0CJ0LbZRb9g5qsdiyzMbwC6WE73d0ig7k4h0Lt+X8dkUDiiV2CQev/6VnelbO/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895847;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FPeFKge3R+vHX683HpBIPRfFm7l1YPpuRk3zcjHqfn4=;
	b=GP7DuWOZBoUrfOeTQIBuuOs6hhEIQKeZVrCOwQomuWzu4AT80wwXXvq+jeKtsYRUExjf
	 sGkmBk2ELYqCbEqP8nRSiR1WlKvWqgVFoDV68fFrexAzgBI1vtAsof3s/K5oQ+yC6BRjq
	 9KTSNmMBS7onhZO/J4KixNNdhaGhp/NkGu6X9axXjb5eGPQmIarrrSQ90LWkWVIfz3534
	 jEF45E69zhEj57N554gJ6Ca8Fq0gwxEYQaSOETaH8ihJassghEIXAxI/TUpRVy2gEO8Cv
	 Ult6+Xv2cxNwYpa/fcgeyWPt+E/0rRHd1AlQLlbTQd1jYLbr8CavoTOUVk15Ern+UaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvNW6BaH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F959606A31F;
	Sat,  2 Jan 2027 13:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvNW6BaH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E3C01F000C4;
	Sat,  2 Jan 2027 13:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895846;
	bh=FPeFKge3R+vHX683HpBIPRfFm7l1YPpuRk3zcjHqfn4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VvNW6BaHI394hhVQSEclcr3Bxzp+lhqL3EIF7Qc5wAuAbOmhQNUyap71PCp+w/9At
	 8zll/s5lYWU6Fb2EtxDbeT4Pg0TfxtAn4yNXQI42fPb9AyeeG2xsT/J33idMm92sQG
	 GaC6cXmm5HUmEQ+HHmYGCpEO7U0IPrdZ1V6Td3qPYm827/uwB5z6Djpb80NwVwTsdP
	 YRc0qB8aMsn7UaBu1oAZbv5ME9X3xhmYNHLtpwOz2K9lm9hufXuPOLEqHvf7WVAPd6
	 mUzuwCYyooWh8AceP25kHX4uEOy1fF1Dqp9+LJNilAEfS95Po0VvIU4Lw38B+gXsAr
	 GbjrtDwFbGosQ==
Date: Sat, 2 Jan 2027 13:17:18 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Joshua Crofts
 <crofts@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 0/2] iio: trigger: serialize pollfunc attach/detach
 and fix loop configfs UAF
Message-ID: <20270102131718.68d0ecc5@jic23-hlaptop>
In-Reply-To: <20270101073943.3638705-1-0xbeac@gmail.com>
References: <20270101073943.3638705-1-0xbeac@gmail.com>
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

On Fri,  1 Jan 2027 15:39:41 +0800
Yuansheng Yang <0xbeac@gmail.com> wrote:

> This 2-patch series serializes IIO trigger pollfunc attach/detach under
> trig->pool_lock and fixes the configfs removal use-after-free in
> iio-trig-loop:
> 
> 1. Hoist trig->pool_lock to iio_trigger_attach_poll_func() and
>    iio_trigger_detach_poll_func() so pool emptiness/weight checks,
>    set_trigger_state() transitions, and IRQ pool updates are serialized
>    across concurrent consumers sharing a trigger.
> 2. Fix the configfs removal use-after-free in iio-trig-loop.
> 
Looks good to me.  I'll let this sit for a little while though to allow
for others to take a look.

Thanks

Jonathan

> Changes in v5:
> - Replace lockdep_assert_held(&trig->pool_lock) with
>   __must_hold(&trig->pool_lock) on iio_trigger_get_irq(),
>   iio_trigger_put_irq(), and __iio_trigger_attach_poll_func() in patch
>   1/2, and drop the now-unused <linux/lockdep.h> include (Jonathan).
> - Drop the Suggested-by tag in patch 1/2 per Jonathan's review.
> - No code changes in patch 2/2 (kept -ENODEV per v4 discussion).
> 
> Changes in v4:
> - Add patch 1/2 to close the pollfunc attach/detach race under
>   trig->pool_lock in drivers/iio/industrialio-trigger.c.
> - Drop `if (loop_trig->task) return -EBUSY;` in
>   iio_loop_trigger_set_state() now that patch 1/2 serializes
>   set_trigger_state() transitions (Jonathan).
> - Move `struct iio_loop_info *trig_info` inside scoped_guard() in
>   iio_trig_loop_remove() and drop the redundant NULL check on trig_info
>   (Jonathan).
> 
> v4: https://lore.kernel.org/r/20261230062749.1388607-1-0xbeac@gmail.com
> v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
> v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
> v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com
> 
> Gemini was used to assist with code path verification, QEMU KASAN
> reproduction, and drafting the patches; the final code and changelogs
> were reviewed and edited by me.
> 
> Yuansheng Yang (2):
>   iio: trigger: serialize pollfunc attach and detach with pool_lock
>   iio: trigger: loop: fix use-after-free on configfs removal
> 
>  drivers/iio/industrialio-trigger.c  | 36 +++++++++++++++++---------
>  drivers/iio/trigger/iio-trig-loop.c | 40 ++++++++++++++++++++++++-----
>  2 files changed, 58 insertions(+), 18 deletions(-)
> 
> base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4

