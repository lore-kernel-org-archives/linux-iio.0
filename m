Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454714;
	b=cAr9lRGOHPc8HVe+ozdk4onq7Wq/YL6hjIwTL+hsf9w5Jzw6apd1c4fQrBo2k759vTog
	 OTj57K1zAIsGqL8F/L6Rd3k/ulKj0V1niMBeaQlzDVbD6APD3wQBdB8E9YmsS5nqjqBnx
	 edLynvgvX6qjuF1YX4Tkfo4unDfrimhQW1ht4AYH4EoutTKqSGhEdm6RtNoXAOcFEM8bd
	 jBWxyypD0P/nF/t9Yp9k1k2TXAyzOorhExLbCyvUKMygoVL+1xiwd6Y7u4Q08qZ6SWeDW
	 8vgsNYHcecm/hVRsxrgV50Vz+hRAmXeF+wWs+ZJx1rLd//2BkOJ6iHPllGa9UvWbhHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454714;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dCI0xGMm1poyvS/H/rFjJIKn7yz/kfhtkSJrDXZjlvQ=;
	b=EZLNBKOdogdQWc6MpybLwY+gLvv+ygofaXEEusmPQm63X2mVqglnts07hXzV2LDGmJtJ
	 oMGp9M/UYW2dJxhNpUt2Ldw5ddCpZpvu5nIceM0P9N9oIpDQURhIViUHVQlW9zPneqruz
	 hm7zRtY5rO6vNsga0ePS/5Q41yZxbhWS588e576TB2oHuijhD9CpYR8Q1NwHvTjFSDPMa
	 Iz0QWM4QdTzZXmvgwrFqixQIAlSgRiThhoW+FgiU8AoEXBSI+cr7K03r+8L8afA8tyPGn
	 nCnqEhW2WxM9KZ0xQhDZaR8ps40IcJwKUbH25K/B525UU721ig0bXuux9gTxH2X93qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CWBPvA1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB46A606A31F;
	Mon, 28 Dec 2026 10:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWBPvA1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1131F000DA;
	Mon, 28 Dec 2026 10:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454714;
	bh=dCI0xGMm1poyvS/H/rFjJIKn7yz/kfhtkSJrDXZjlvQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CWBPvA1/XJKswgf6K+ikkbYAjngYY8Z21EBWTRSzUv5GYj2liKTuDB17y/PsXiqna
	 WssQQqxToU8aw4OZOevIRRwMjiHv4rPQePeeh7SGa1UbII3WS/7CI/JCHihkpNkOqK
	 i/hFqfWOZm3QEGRu2uP8DoHiLcywnWaNyp7uCazuGBh7YVOS55M20bu6QpD14upxx1
	 khhuo6s17sn/wlgQjkJgdU5w8fh3svE0TEXvuw56NfVErIID4Rv6lctHLu4/iXV8UE
	 xFvtKgPsien3EgwIkAIGeu7FL1lded6BQewdOZXlTU3anEIVJLLasf6Y/t0pYf0iiX
	 tWBgnuFZSmksg==
Date: Mon, 28 Dec 2026 10:45:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
 joshua.crofts1@gmail.com, u.kleine-koenig@baylibre.com,
 siratul.islam@linux.dev, maxwell@maxwelld.cc, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v6 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261228104503.4ddd3bbb@jic23-hlaptop>
In-Reply-To: <0d8f1a6f099fe67a513865cb16a75e7911515f69.1798434146.git.akhilesh.patil@linux.dev>
References: <cover.1798434146.git.akhilesh.patil@linux.dev>
	<0d8f1a6f099fe67a513865cb16a75e7911515f69.1798434146.git.akhilesh.patil@linux.dev>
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

On Mon, 28 Dec 2026 05:24:02 +0000
Akhilesh Patil <akhilesh.patil@linux.dev> wrote:

> Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> Use serdev interface to communicate with sensor over UART.
> Implement read co2, get software revision, get instrument number
> commands.

Tidy up the wrap for v7.
New line per sentence is not helpful. If you want paragraphs add
a blank line between them otherwise:
"
Add driver for Aosong ASAIR ACD10 carbon dioxide sensor. Use serdev 
interface to communicate with sensor over UART. Implement read co2, get 
software revision, get instrument number commands.
"

Wrap to around 75 chars (some prefer 72 or 74, but not 65ish.

> 
> Tested on TI am62x sk board on UART5 with 1200 baud rate.
> 
> Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>

A few minor things inline, most following up on comments Andy made on
earlier versions given that was the outstanding feedback. + a few things
I noticed on a fresh read through.

> ---
>  MAINTAINERS                   |   1 +
>  drivers/iio/chemical/Kconfig  |  10 +
>  drivers/iio/chemical/Makefile |   1 +
>  drivers/iio/chemical/acd10.c  | 385 ++++++++++++++++++++++++++++++++++
>  4 files changed, 397 insertions(+)
>  create mode 100644 drivers/iio/chemical/acd10.c
> 

> diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> new file mode 100644
> index 000000000000..4670a66ebea0
> --- /dev/null
> +++ b/drivers/iio/chemical/acd10.c
> @@ -0,0 +1,385 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Aosong ACD10 CO2 gas sensor driver
> + *
> + * Copyright (c) 2026 Akhilesh Patil <akhilesh.patil@linux.dev>
> + *
> + * Datasheet:
> + * https://www.es.co.th/Schemetic/PDF/ACD10.PDF
> + *
> + * TODO additional features:
> + *	1) single-point calibration feature.
> + *	2) Sensor preheat wait feature.

Whilst I'd be fine with not listing todo at all, if you want to use a
bulleted list, not a numbered one. That makes for less churn when if you
do current point 1 first!

> + */

> +static const struct acd10_cmd_info cmd_info[] = {
> +	[ACD10_CMD_READ_CO2] = {
> +		.cmd_code = 0x01,
> +		.tx_frame_len = 5,
> +		.tx_data_len = 0,
> +		.rx_frame_len = 9,
> +	},
> +
> +	[ACD10_CMD_CAL] = {
> +		.cmd_code = 0x03,
> +		.tx_frame_len = 7,
> +		.tx_data_len = 2,
> +		.rx_frame_len = 5,
> +	},
> +
> +	[ACD10_CMD_READ_SWREV] = {
> +		.cmd_code = 0x1E,
> +		.tx_frame_len = 5,
> +		.tx_data_len = 0,
> +		/*
> +		 * Note: datasheet says SW rev response is D1-D11 with D11 reserved.

Trivial but does the datasheet refer to this as a SW rev, or Software Revision.
The one I found calls it a software version and we should be matching that naming.
I'd just spell it out.  Same applies to the function naming to get it.


> +		 * However, sensor actually sends only D1-D10 (10 bytes).
> +		 * Hence, rx_frame_len is 15 and not 16.
> +		 */
> +		.rx_frame_len = 15,
> +	},
> +
> +	[ACD10_CMD_READ_INS_NUM] = {
> +		.cmd_code = 0x1F,
> +		.tx_frame_len = 5,
> +		.tx_data_len = 0,
> +		.rx_frame_len = 15,
> +	}
> +};

> +
> +/*
> + * Do transfer based on command and fill acd10->buf with received data.
> + * Caller of this function should use mutex acd10->lock.

No need for the comment on lock given the __must_hold marking
makes this obvious.

> + */
> +static int acd10_serdev_transfer(struct acd10_state *acd10, enum acd10_cmds cmd)
> +				 __must_hold(&acd10->lock)
> +{
> +	struct serdev_device *serdev = acd10->serdev;
> +	struct device *dev = &serdev->dev;
> +	int ret;
> +
> +	/* Prepare transmit buffer along with checksum and send over serial */
> +	acd10->buf[ACD10_FRAME_START_IDX] = ACD10_FRAME_START;
> +	acd10->buf[ACD10_FRAME_FIXED_CODE_IDX] = ACD10_FRAME_FIXED_CODE;
> +	acd10->buf[ACD10_FRAME_DATA_LEN_IDX] = cmd_info[cmd].tx_data_len;
> +	acd10->buf[ACD10_FRAME_CMD_CODE_IDX] = cmd_info[cmd].cmd_code;
> +	acd10->buf[cmd_info[cmd].tx_frame_len - 1] =
> +		acd10_get_checksum(acd10->buf, cmd_info[cmd].tx_frame_len);
> +	acd10->buf_idx = 0;
> +	acd10->rx_expected_len = cmd_info[cmd].rx_frame_len;
> +	reinit_completion(&acd10->buf_ready);
> +
> +	ret = serdev_device_write(serdev, acd10->buf, cmd_info[cmd].tx_frame_len,
> +				  ACD10_SERDEV_TIMEOUT);
> +	if (ret < 0)
> +		return ret;
> +	if (ret != cmd_info[cmd].tx_frame_len)
> +		return -EIO;
> +
> +	/* Wait till we receive expected number of bytes for sent cmd */
> +	ret = wait_for_completion_interruptible_timeout(&acd10->buf_ready,
> +							ACD10_SERDEV_TIMEOUT);
> +	if (ret < 0)
> +		return ret;
> +	if (!ret)
> +		return -ETIMEDOUT;
> +
> +	if (acd10->buf[ACD10_FRAME_START_IDX] != ACD10_FRAME_START ||
> +	    acd10->buf[ACD10_FRAME_FIXED_CODE_IDX] != ACD10_FRAME_FIXED_CODE) {
> +		dev_err(dev, "RX frame invalid\n");
> +		return -EIO;
> +	}
> +
> +	if (acd10->buf[ACD10_FRAME_DATA_LEN_IDX] > ACD10_FRAME_DATA_LEN_MAX)
> +		return -EIO;
> +
> +	/* Validate command echo in the frame received from the sensor */
> +	if (acd10->buf[ACD10_FRAME_CMD_CODE_IDX] != cmd_info[cmd].cmd_code)
> +		return -EIO;
> +
> +	if (acd10->buf[cmd_info[cmd].rx_frame_len - 1] !=
> +	    acd10_get_checksum(acd10->buf, cmd_info[cmd].rx_frame_len)) {
> +		dev_err(dev, "Checksum error\n");
> +		return -EIO;
> +	}
> +
> +	return 0;
> +}
> +
> +static int acd10_get_sw_rev(struct iio_dev *indio_dev)
> +{
> +	struct acd10_state *acd10 = iio_priv(indio_dev);
> +	struct device *dev = &indio_dev->dev;
> +	int ret;
> +
> +	guard(mutex)(&acd10->lock);
> +
> +	ret = acd10_serdev_transfer(acd10, ACD10_CMD_READ_SWREV);
> +	if (ret)
> +		return ret;
> +
> +	dev_dbg(dev, "Software revision: %.10s\n", &acd10->buf[ACD10_FRAME_DATA_START_IDX]);

As above, the datasheet calls it a version not a revision.  They can have the same meaning
for a given bit of software or a revision can be a finer grained change.
Anyhow, match datasheet naming + good to add a Datasheet tag to the tags
block for the commit so we know what datasheet you are using.

> +
> +	return 0;
> +}


