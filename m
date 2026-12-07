Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602015;
	b=YRNhGHvY6q17T0UjfiWhEysW/AprQOYZnUCRUHAS6Be67SLBJILlLt0cge6KRVTNoAdW
	 qDhvk6cjfamD3NLghTJ/p6U37BAo83y1QHZSSZ4zVyTunjQogwBMtYhoQ/h1CRKAxz4nD
	 BBcTix0JP1TEwYSPxT/h6QBBaktEBZ5ZR/0zQtqF4uSYl4XHP3QuqzYwUc044s/v8Ty7h
	 AXeAvqGuUfxdQmqtpTnkR9Cgpl1j9kHGeHhGefrN6zPYI98t13H4tblo0QgJR153ltjVB
	 bdGG9alr3fG13WGsZYaC007nwQfDawiPHfmT14lJSaHE8oGdplMbCPNQfpr6dg9HsWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602015;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9uVkYLSWtbH+HFiZsd+8PUpLj6UxhxSi29fTojYbkyY=;
	b=PoXq63Ah+ipuAs0W1BEO5VRjIpfmLWQL0aoABd8oR9BW/cJUoPFIr9KaXmTr8O/YdDYg
	 mzY/pt7qAHm3gCwpKtMVCVDxULd57SXVEJbLlv8RT2WyKIkpaaamcXpo4muOnTvrO/WRG
	 rJWIFjGoqEddiN46osq1hqibQiwAR7SJDWZ4k/czQrEZrCy/w6jSW762XOByb+ivECuav
	 XOIP8aNUz0w7/6CFckdC7ZFu4YKSExL7pmQh37DVpiQIPGmHsfbO6z16sGFw5skEfSwjW
	 WGNfrs3ZFitOSu/I+jrYvVQYqawOpN3sLARsedjebveXfrQmSbA3y+RQSJdCUhfBEMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by8yZPFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C40C606A31F;
	Mon,  7 Dec 2026 00:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by8yZPFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9909A1F0093B;
	Mon,  7 Dec 2026 00:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796602014;
	bh=9uVkYLSWtbH+HFiZsd+8PUpLj6UxhxSi29fTojYbkyY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=by8yZPFDBUtdrrkuywmMYv17zYHYegDJPlitCzLXJSpClreZ/97flBMs0F4Tk6iyt
	 lK1QPQGSK52OHJUnDIy3O6cPice9BQq0BFIrjij2hCK/dvUxHLiemEpVQTp0rDzF7e
	 DZR34ruPJvsGX/HZD0/7Rxd0by7elEOG7wW4yqFko/WIhKw8BGrTAdjoir3qtVmYHt
	 LirPqiVwXgJ0H9IbKXo1C543rYQJUJFVtLvfl0FRDWWDEAY1/1fNTislR8fnvZNbrN
	 hgUKHEv2SS430cKpXd0BPmh1udmUMq5ZTb9mqHSe31b+Y6eEc+PhPw8pSlf2lIas/U
	 dd8XdJpMuCLbw==
Date: Mon, 7 Dec 2026 00:06:50 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org,
 linux-staging@lists.linux.dev, linux@analog.com, Marcelo Schmitt
 <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v2 5/7] staging: iio: impedance-analyzer: ad5933: keep
 old values on failed writes
Message-ID: <20261207000650.4b40028a@jic23-hlaptop>
In-Reply-To: <20261205072727.72026-6-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
	<20261205072727.72026-6-punnaysharma805@gmail.com>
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

On Sat,  5 Dec 2026 12:57:25 +0530
Punnay Sharma <punnaysharma805@gmail.com> wrote:

> ad5933_store() updates the driver's copy of a setting before it writes
> the setting to the chip. If the I2C write fails, userspace gets the
> error, but the driver keeps the new value.
> 
> For out_altvoltage0_raw (output range) and in_voltage0_scale (PGA
> gain), the new bits stay in ctrl_hb. ad5933_cmd() sends ctrl_hb with
> every command, so the next buffer enable programs the failed setting
> anyway. For example, if echo 198 > out_altvoltage0_raw fails, the next
> sweep still runs with the 198 mV range. For
> out_altvoltage0_settling_cycles and out_altvoltage0_frequency_points,
> the attribute reads back a value that never reached the chip.
> 
> Save a copy of st->settings before the switch and put it back when the
> write fails.
> 
> This doesn't cover a write that fails halfway. settling_cycles and
> freq_points are two bytes each, and ad5933_i2c_write() sends them one
> byte at a time. If only the second byte fails, the chip keeps the new
> first byte until the next good write to that attribute. The driver did
> the same before this change.
> 
> Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
> Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
It's in staging so I'm no that worried about minimal commits.

Use ACQUIRE and guard() as suggested below and update settings
after we have no error paths to take.  That may make the previous patch
less useful, I'm not entirely sure!

Jonathan


> ---
> 
> Notes:
>     v2: save and restore the settings as one struct, with the new
>     declaration in reverse xmas tree order. Say what happens when only the
>     second byte of a write fails. Depends on patch 4.
>     
>     Tested in a virtme-ng VM with a throwaway copy of i2c-stub that makes
>     the next write fail with -EIO. The copy is test code only. I have no
>     AD5933 hardware, so this does not show a real bus error.
>     
>     Before: echo 198 > out_altvoltage0_raw fails with -EIO but reads back
>     198. echo 1 > in_voltage0_scale fails but reads back 1. After a buffer
>     enable and disable, 0x80 is 0xa3, so the chip got both failed settings.
>     A failed settling_cycles write of 1023 reads back 1020, but 0x8A/0x8B
>     still hold 100. A failed freq_points write of 200 reads back 200,
>     but 0x88/0x89 still hold 100.
>     
>     After: each failed write reads back the old value, and 0x80 stays 0xa0.
>     The same writes without a failure give the same results as before.
>     
>     With byte 2 of the write failing, settling_cycles 100 -> 1023 leaves
>     0x0664 in 0x8A/0x8B (400 cycles), and points 100 -> 511 leaves 0x0164
>     (356) in 0x88/0x89. Both attributes read back 100. The registers are the
>     same on the base tree, but the attributes read back 1023 and 511 there.
> 
>  drivers/staging/iio/impedance-analyzer/ad5933.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
> index 6c6b087e3e26..6c795e537942 100644
> --- a/drivers/staging/iio/impedance-analyzer/ad5933.c
> +++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
> @@ -380,6 +380,7 @@ static ssize_t ad5933_store(struct device *dev,
>  	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
>  	struct ad5933_state *st = iio_priv(indio_dev);
>  	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
> +	struct ad5933_settings old_settings;
>  	u16 val;
>  	int i, ret = 0;
>  	__be16 dat;
> @@ -394,6 +395,8 @@ static ssize_t ad5933_store(struct device *dev,
>  		return -EBUSY;
>  
>  	mutex_lock(&st->lock);
> +	old_settings = st->settings;

Can we not just delay updating st->settings until we succeed?
That way we don't need to put it back on failure paths.

> +
>  	switch ((u32)this_attr->address) {
>  	case AD5933_OUT_RANGE:
>  		ret = -EINVAL;
> @@ -447,6 +450,9 @@ static ssize_t ad5933_store(struct device *dev,
>  		ret = -EINVAL;
Can directly return these.
>  	}
>  
> +	if (ret)
> +		st->settings = old_settings;
> +
>  	mutex_unlock(&st->lock);
Can be handled via a guard.
>  
>  	iio_device_release_direct(indio_dev);
This can be handled via the ACQUIRE magic for claiming direct mode.

Those changes only work if we delay updating st->settings though.


