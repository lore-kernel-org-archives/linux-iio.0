Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796516067;
	b=thrr977kxqsD7t1x+iNOwPFZkSVIc35i+P9U/z63LnNz2ENj1yxXPFSJa9xM3sgDUAW6
	 8faPMfgVHBaVOzxX1hBWLqAbFGaSa7XaeTpgGuwx5KKnoXWwlNscMfQAsgc+pxrNgv830
	 jf0Gc0cr/8qtzVMypVzZUxsfsTBj45h8LCFSK0tlk80g9AR6O0nSZvqBmB+iNrubFD+LE
	 j8ElDEqer4XorJKAuHiipnqyPaq41Aw//zZyI33+wuLjoiaIFiZHFUmybq892SVId9dG7
	 Z+emGJg9RxNQBMILW1VsljsHot3808JW26HT7BCTBkVc/Zhm86vep1elz44fvblqoSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516067;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xNjvrE8UbFbN7KyRJDhnikRl2zSUp4dw0f6d3zBB/0E=;
	b=f26JvtwP5o209EbEmdYxQwJ7hL2UwO0nXbV9EV6XRtxhYZfiKl5jLRD35dXgaA6CLGph
	 bk0sosnBbmnPfL2kvp9ylnFWzWqh0s7eK9GeN52MH2BM1DLobwysjIWKX2OFg4deskQ/f
	 EXVDk0RlfKZi+3MeKRGlL8gTRikA+bbYVfsadJcjlWpVg2EZ81A5UnFB5eG6jSoQHZ+lm
	 I55BRU/6xtJ9u0cjRPKocA2aHiHz9IxaYCXyra0CM0HQwS/J0pBCHZyiv+c0XLWGnr7O6
	 rID4/V7TYv0pS/WXVjz4pYEDmvGzEAEMFS/JLQh2ah2sHvopOdKA9pjEZaZOHt1ocKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deWHHDjz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9866F606A31F;
	Sun,  6 Dec 2026 00:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deWHHDjz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5F551F0092B;
	Sun,  6 Dec 2026 00:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796516067;
	bh=xNjvrE8UbFbN7KyRJDhnikRl2zSUp4dw0f6d3zBB/0E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=deWHHDjzAwH/hYtE2ZBwPRLUQcqdQINf5q9uOVpPcLTG5wdAiHBPR+H5x7syGGIiX
	 BW8lkG9zsGcAELMY33SvzDFh3Z+pwSAdDXM2BBzhZULoGIANBZPJtSDk3XEMy4KUH3
	 U1heTZao33bm/ogZPMiOpUpg3VWU/z9fMLdnFZn8/gyZfLQFMJKHBnQ17yG1B1TIWi
	 PJ/iaSou1cSUsrojMNkDVD6JI8l6UohKXZE+cOvVLK1YaWdOlfoTYgqCKL/HMbx4wU
	 9UV0F1tzVVZ8n5ay0aSd2kPvLvTe4QFbNrGNLaKElyYDZ8YvDWm8CxGWQq6QULNyPo
	 ZzxzR7UKIs95w==
Date: Sun, 6 Dec 2026 00:14:22 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
 joshua.crofts1@gmail.com, maxwell@maxwelld.cc,
 u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v2 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261206001422.1e54c47b@jic23-hlaptop>
In-Reply-To: <8aad2c61de154bd9ffc82aa94747da6fa8333687.1796211342.git.akhilesh.patil@linux.dev>
References: <cover.1796211342.git.akhilesh.patil@linux.dev>
	<8aad2c61de154bd9ffc82aa94747da6fa8333687.1796211342.git.akhilesh.patil@linux.dev>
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

On Wed, 2 Dec 2026 12:25:22 +0000
Akhilesh Patil <akhilesh.patil@linux.dev> wrote:

> Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> Use serdev interface to communicate with sensor over UART.
> Implement read co2, get software revision, get instrument number
> commands.
> 
> Tested on TI am62x sk board on UART5 with 1200 baud rate.
> 
> Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
There is one bit off feedback from sashiko.
https://sashiko.dev/#/patchset/cover.1796211342.git.akhilesh.patil%40linux.dev

I think it is a 'yes but we don't care' case but please take
a look and confirm if so.

Just a couple of other small things to add to Uwe's comments

Thanks

Jonathan
> diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> new file mode 100644
> index 000000000000..a77dde636ea7
> --- /dev/null
> +++ b/drivers/iio/chemical/acd10.c

> +struct acd10_state {
> +	struct serdev_device *serdev;
> +
> +	/* Lock to acquire during CMD/RESP sequence */
> +	struct mutex lock;
> +	struct completion buf_ready;
> +
> +	/* Single buffer to hold tx and rx data */
> +	u8 buf[16];
> +	u8 buf_idx;
> +	u8 rx_expected_len;
> +
> +	u8 sw_rev[16];

Noted below that this is only used in one function, don't
store it in here. If you need it at all, it is small enough to
have on the stack.

> +	u8 inst_num[16];
> +};

> +
> +static int acd10_get_sw_rev(struct iio_dev *indio_dev)
> +{
> +	struct acd10_state *drv_state = iio_priv(indio_dev);
> +	struct device *dev = &indio_dev->dev;
> +	int ret;
> +
> +	guard(mutex)(&drv_state->lock);
> +
> +	ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_SWREV);
> +	if (ret)
> +		return ret;
> +
> +	memcpy(drv_state->sw_rev, &drv_state->buf[ACD10_FRAME_DATA_START_IDX], 10);
> +	drv_state->sw_rev[10] = '\0';

No point in keeping a copy around as only used for this print.

> +
> +	dev_dbg(dev, "Software revision: %s\n", drv_state->sw_rev);

Can you use
	dev_dbg(dev, "Software revision: %.10s\n", &drv_state->buf[ACD10_FRAME_DATA_START_IDX]);
to get same result?

> +
> +	return 0;
> +}


> +
> +static IIO_DEVICE_ATTR_RO(serialnumber, 0);
> +
> +static struct attribute *acd10_attrs[] = {
> +	&iio_dev_attr_serialnumber.dev_attr.attr,
> +	NULL,

No trailing comma on a terminating entry like this.
Nothing can come after it, so let us not make it easy for anyone to
make a mistake and add something there!

> +};


