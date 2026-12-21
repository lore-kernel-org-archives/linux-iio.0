Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797827313;
	b=ilcfnn4r94ZSkoFbGphAG87usKRcdPzmHLu5R+b+Y5/fkJjREexmNh0XwlGWCAliqqLs
	 af8nODHoyuDGZAZuKdEJt8/kRPVMoEgHovbT8TSmkJ4wQwGReePdFrl1uZfNx6iTjqCHN
	 S+85i+xfLkZrTzeMJ9DgSwlVrO6vBtLYOzfblgfnw60m9I6jsFkpHQAmg02Dte4k1h5I4
	 Xr+6BR7m8vnZGJN94+BET3w4+t1TqgmqcGb2i2jCZPpSE/pmiAstP5SRzB12RGedgBeA0
	 9Ae7W9ajp0Uu5jIHZjE5jaWwt1M6/BXveGPHGnWeZdf3Fh7rIuCCuzA2ovRIz7G19zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797827313;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ODwqFi2Icnmqzl53NwNqMfeqIQ0KAZ/9PO/W4RMu4ZU=;
	b=NzODP3PFpb6k3htqXf2L7VpmIn9kT8AOktBsUlMP68YT/SDHW0a/jRn4BbeKiuAEm2bG
	 zaVpM/DDHBFp7/hd+DA0YfwfJ7JnPIbFzkzfQuU6v1IyiVNDeADe414BLtggsMUCvhsH8
	 0nSx7700YDDRKMIWw5NC6GMd6+83EsNNLbbElTQTRvDpaxhMk5lxIzFfMaVOj1Bqh39Wf
	 9kBH34s96G6nsyKJeVQMN8cjGXgve/P4NqNjPrY0aatRhHx6Y6l8eQvw77J1EFiwPaB/5
	 p+KBrmZvG6ac3kW86N6+unvb7cbZB5Zf0vrg0lhHzQYw6+x6Wa7rxUu8sPlB6dVHQDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EuO6mpjy;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8048606A332
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 04:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8048606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EuO6mpjy
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uAYjCmADtZL6ScG3SxmlsA47sOqIVAdxaW4X3TpdoxI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797827310; v=1; x=1798432110;
 b=EuO6mpjyAwlBBuUg0a03sTaWeni6XmAPiLNdIveVsxX3USXothkxGv7OfCG3j8aK71RyfkX0
 dE64vRLyDicFE3p5ubugDY3wFETDhzu3OVYLAg3rSiy5Bajg+YP+0VSmUJNdty9EA5rPG8RUoW+
 a6AM350rZt4uxxCOGLag1rG8=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d6aa9811a5228d91;
	Mon, 21 Dec 2026 04:28:30 +0000
X-Mizu-Trace-ID: d6aa9811a5228d91
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 04:28:24 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v4 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261221042824.GA2684239@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1797475662.git.akhilesh.patil@linux.dev>
 <5f4aba345d31d288ca2ac26354c3cb0e228a4908.1797475662.git.akhilesh.patil@linux.dev>
 <ayQMoO_tAeqsy_HG@ashevche-desk.local>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayQMoO_tAeqsy_HG@ashevche-desk.local>

On Thu, Dec 17, 2026 at 06:24:00PM +0200, Andy Shevchenko wrote:
> On Thu, Dec 17, 2026 at 04:30:18AM +0000, Akhilesh Patil wrote:
> > Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> > Use serdev interface to communicate with sensor over UART.
> > Implement read co2, get software revision, get instrument number
> > commands.
> > 
> > Tested on TI am62x sk board on UART5 with 1200 baud rate.
> 
> ...
> 
> > +CONTEXT_ANALYSIS_acd10.o := y
> 
> Why?

Well, this comes from Jonathan's review comment on v1:
https://lore.kernel.org/linux-iio/20261122192823.6a3430e6@jic23-hlaptop/
Where he had suggested to add __must_hold() markings.

Wihout this LLVM does not do context analysis on the driver at compile 
time.

When I compile kernel with LLVM compiler, without this line, warnings 
are not generated. Hence this needs to be enabled in Makefile so locking 
is checked by LLVM at compile time.

Pasting comment from v1 below for reference:
===
> > +/*
> > + * Do transfer based on command and fill drv_state->buf with 
> > received data.
> > + * Caller of this function should use mutex drv_state->lock.
> 
> __must_hold() markings can change that documentation to something 
> enforced
> but the static analysis tools.

Okay. I use GCC, but I got to know with LLVM it can help fix locking at 
compile time. So, added __must_hold() and did quick compile check with 
LLVM, this will also need taking lock in get sw rev and instrument num 
functions. Locks are not needed there as they are only called during 
probe, but no harm adding it, hence added lock there as well. Added 
entry in Makefile also.

drivers/iio/chemical/acd10.c:184:8: warning: calling function 
'acd10_serdev_transfer' requires holding mutex
      'iio_priv(indio_dev).lock' exclusively [-Wthread-safety-analysis]
              184 |         ret = acd10_serdev_transfer(indio_dev, 
              drv_state, ACD10_CMD_READ_SWREV);
                            |               ^
===

> 
> ...
> 
> > +#include <linux/array_size.h>
> > +#include <linux/bits.h>
> > +#include <linux/cleanup.h>
> > +#include <linux/completion.h>
> > +#include <linux/dev_printk.h>
> > +#include <linux/errno.h>
> 
> > +#include <linux/iio/iio.h>
> > +#include <linux/iio/sysfs.h>
> 
> Move it to a group...

Sure.

> 
> > +#include <linux/jiffies.h>
> > +#include <linux/module.h>
> > +#include <linux/mutex.h>
> > +#include <linux/regulator/consumer.h>
> > +#include <linux/serdev.h>
> > +#include <linux/string.h>
> > +#include <linux/sysfs.h>
> > +#include <linux/types.h>
> > +#include <linux/unaligned.h>
> > +
> 
> ...somewhere here.

Moved all iio includes here as a group.

> 
> > +#define ACD10_SERIAL_BAUDRATE		1200
> > +#define ACD10_SERDEV_TIMEOUT		msecs_to_jiffies(500)
> 
> ...
> 
> > +struct acd10_state {
> > +	struct serdev_device *serdev;
> > +
> > +	/* Lock to acquire during CMD/RESP sequence */
> > +	struct mutex lock;
> > +	struct completion buf_ready;
> > +
> > +	/* Single buffer to hold tx and rx data */
> > +	u8 buf[16];
> > +	u8 buf_idx;
> > +	u8 rx_expected_len;
> > +
> > +	u8 inst_num[10];
> 
> __nonstring

Used __nonstring to make GCC aware that do not expect null terminator.
u8 inst_num[10] __nonstring;

> 
> > +};
> 
> ...
> 
> > +static const struct acd10_cmd_info cmd_info[] = {
> > +	[ACD10_CMD_READ_CO2] = {
> > +		.cmd_code = 0x01,
> > +		.tx_frame_len = 5,
> > +		.tx_data_len = 0,
> > +		.rx_frame_len = 9,
> > +	},
> > +
> > +	[ACD10_CMD_CAL] = {
> > +		.cmd_code = 0x03,
> > +		.tx_frame_len = 7,
> > +		.tx_data_len = 2,
> > +		.rx_frame_len = 5,
> > +	},
> > +
> > +	[ACD10_CMD_READ_SWREV] = {
> > +		.cmd_code = 0x1E,
> > +		.tx_frame_len = 5,
> > +		.tx_data_len = 0,
> > +		/*
> > +		 * Note: datasheet says sw rev response is D1-D11 with D11 reserved.
> 
> SW rev
> 
> or even
> 
> SWREV
> 
> (assuming this is the acronym used in the datasheet for this register).
> 

Sure. "sw rev" --> "SW rev"

> > +		 * However, sensor actually sends only D1-D10 (10 bytes).
> > +		 * Hence, rx_frame_len is 15 and not 16.
> > +		 */
> > +		.rx_frame_len = 15,
> > +	},
> > +
> > +	[ACD10_CMD_READ_INS_NUM] = {
> > +		.cmd_code = 0x1F,
> > +		.tx_frame_len = 5,
> > +		.tx_data_len = 0,
> > +		.rx_frame_len = 15,
> > +	}
> > +};
> 
> ...
> 
> > +	drv_state->buf[ACD10_FRAME_START_IDX] = ACD10_FRAME_START;
> 
> Be consistent and do *not* rush. I already commented on previous version which
> is not addressed here. Wait at minimum 24h for the simple changes and a few
> days like for this. I would *not* expect to see any new version before Monday.

OK.
Changed drv_state --> acd10 everywhere in the driver code.

> 
> ...
> 
> > +static size_t acd10_receive_buf(struct serdev_device *serdev,
> > +				const u8 *data, size_t len)
> > +{
> > +	struct iio_dev *indio_dev = serdev_device_get_drvdata(serdev);
> > +	struct acd10_state *acd10 = iio_priv(indio_dev);
> > +	size_t consume;
> > +
> > +	consume = min3(len, acd10->rx_expected_len, sizeof(acd10->buf) - acd10->buf_idx);
> 
> This requires minmax.h.

Added <linux/minmax.h> in includes to follow IWYU.

> 
> > +	for (unsigned int i = 0; i < consume; i++)
> > +		acd10->buf[acd10->buf_idx++] = data[i];
> > +
> > +	acd10->rx_expected_len -= consume;
> > +
> > +	if (acd10->rx_expected_len == 0) {
> > +		acd10->buf_idx = 0;
> > +		complete(&acd10->buf_ready);
> > +	}
> > +
> > +	return len;
> > +}
> 
> ...
> 
> > +	baudrate = serdev_device_set_baudrate(serdev, ACD10_SERIAL_BAUDRATE);
> 
> > +	dev_dbg(dev, "baud rate set to: %u\n", baudrate);
> 
> Do we really need this? The below check and error message already enough to
> tell the same information (just needs to be deducted from: driver probed
> successfully, driver didn't spill the below error message).
> 

Removed. Agree.
Not needed. This was just for debug. It can be removed. 

> > +	if (baudrate != ACD10_SERIAL_BAUDRATE)
> > +		return dev_err_probe(dev, -EIO, "baud rate expected: %u, got: %u\n",
> > +				     ACD10_SERIAL_BAUDRATE, baudrate);
> 
> -- 
> With Best Regards,
> Andy Shevchenko

Thanks for the review.
I have posted v5 with these comments addressed.

Regards,
Akhilesh

