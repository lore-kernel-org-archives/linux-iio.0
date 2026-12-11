Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961577;
	b=vwh74ExltYWLSWqYRb3OPP4e4DZADtTOf2+tpCJjwd3nvRl45En2Vr/4yEk1V8DEaYcK
	 +fbnzD5VRCrY3T/yrMdHGiOjyBOhC0F+6OdQxkCQJOr39eaVDJ9oUe5tqoaLdtYsKT7mV
	 afvHtzQdGCS73XsXWFchctOdWOSPhpsK5j/bUhqqR4ZaBDzvbVIF7Et/Zo9dJcrkNgZeG
	 X7rLX2qjGhVO7NK/8Cu5JsutfUVahPPmK4FEpSNkuvpEuJO1COqFfnlbsR57EpQjJcNIn
	 XVTiCIAVljLL9v9oQg395sAn2DlIkPmOKTU4g27nk0JfJPcbl/qm/5ver1ygmZMH6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961577;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3ciLveJ2aoQ6K+UZklyP4WwexW1Br1rh5mj2vxCc+W4=;
	b=whywdFX+0QvVNhTDKW0qhi3e1tPZbNxn//1Ek+cyKM+ZDkg+JYcJfyMGqxi8q2B8EKmd
	 A07qnylCPOinEKdbLKntZ6WhH8JtUOC8HvJ41EX7x09NnW/ROB1S4X9nyzQsWN1tUXcTA
	 4R6xZ/BZu4qybnbOcXF8NmHtvh5GNmvVB6Yg0z7oiyYfHaknl74buY1wlkc4t5yiOnJW1
	 PMpUK9cNJRjPm38xDLJ6S2AAbu7Bk0T7pY3LlYseJ4YHF866a1+YIXabMVweummKTy8rZ
	 bDUsy3WmJ9TDkvCxtIsopF2H+ldQ7mv+Lxfm5CRfrNYpmNTg9ZdrK7HpAuhyY5/3Ukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fWkUy1Vk;
	arc=none smtp.remote-ip=91.218.175.141
Received: from mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9D2606A31D
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 03:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fWkUy1Vk
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jwB5czn5E4x57RCuTnzX3cAzO5Rb1KfMG/ePIIoKYZU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796961575; v=1; x=1797566375;
 b=fWkUy1Vk+4rPL1pKJgQR+onCqgSAmB+887X00KxhPohgqdN1XSFLp6su43xaA2n5ba6BMhEp
 VdSs0oRzbCGCGBSdOVD65ec27yXd8NdFNEevP5w6b3nq/QPYlPjkVkhtgbN985ro0IaZ90XnpY3
 cUKDWhmO+09s41jtHBO1W72o=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3a29738a279f5f2d;
	Fri, 11 Dec 2026 03:59:34 +0000
X-Mizu-Trace-ID: 3a29738a279f5f2d
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 03:59:25 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, maxwell@maxwelld.cc,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v2 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261211035925.GA486261@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1796211342.git.akhilesh.patil@linux.dev>
 <8aad2c61de154bd9ffc82aa94747da6fa8333687.1796211342.git.akhilesh.patil@linux.dev>
 <20261206001422.1e54c47b@jic23-hlaptop>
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
In-Reply-To: <20261206001422.1e54c47b@jic23-hlaptop>

On Sun, Dec 06, 2026 at 12:14:22AM +0000, Jonathan Cameron wrote:
> On Wed, 2 Dec 2026 12:25:22 +0000
> Akhilesh Patil <akhilesh.patil@linux.dev> wrote:
> 
> > Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> > Use serdev interface to communicate with sensor over UART.
> > Implement read co2, get software revision, get instrument number
> > commands.
> > 
> > Tested on TI am62x sk board on UART5 with 1200 baud rate.
> > 
> > Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
> There is one bit off feedback from sashiko.
> https://sashiko.dev/#/patchset/cover.1796211342.git.akhilesh.patil%40linux.dev
> 
> I think it is a 'yes but we don't care' case but please take
> a look and confirm if so.

Reviewed sashiko feedback.
Yes. It can happen, but according to me, very less likely.
Even if this happens under rare case, next transfer will cleanly reset 
frame related variables before transfer.

in v1, sashiko pointed out buffer overflow around this area, which was
important problem to address, that got fixed in v2.

Hence, with my human judgement, I agree with you 'yes but we don't care' 
and keep this case in mind. I can revisit it, if, in case any human 
reviewer raise concern.

> 
> Just a couple of other small things to add to Uwe's comments
> 
> Thanks
> 
> Jonathan
> > diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> > new file mode 100644
> > index 000000000000..a77dde636ea7
> > --- /dev/null
> > +++ b/drivers/iio/chemical/acd10.c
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
> > +	u8 sw_rev[16];
> 
> Noted below that this is only used in one function, don't
> store it in here. If you need it at all, it is small enough to
> have on the stack.

Sure. Removed sw_rev[] member from acd10_state as it is only used for 
one time debug print during probe. No runtime use.

> 
> > +	u8 inst_num[16];
> > +};
> 
> > +
> > +static int acd10_get_sw_rev(struct iio_dev *indio_dev)
> > +{
> > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > +	struct device *dev = &indio_dev->dev;
> > +	int ret;
> > +
> > +	guard(mutex)(&drv_state->lock);
> > +
> > +	ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_SWREV);
> > +	if (ret)
> > +		return ret;
> > +
> > +	memcpy(drv_state->sw_rev, &drv_state->buf[ACD10_FRAME_DATA_START_IDX], 10);
> > +	drv_state->sw_rev[10] = '\0';
> 
> No point in keeping a copy around as only used for this print.

ACK.

> 
> > +
> > +	dev_dbg(dev, "Software revision: %s\n", drv_state->sw_rev);
> 
> Can you use
> 	dev_dbg(dev, "Software revision: %.10s\n", &drv_state->buf[ACD10_FRAME_DATA_START_IDX]);
> to get same result?

Sure.
Removed sw_rev member and directly print from drv_state->buf with format 
%.10s 

> 
> > +
> > +	return 0;
> > +}
> 
> 
> > +
> > +static IIO_DEVICE_ATTR_RO(serialnumber, 0);
> > +
> > +static struct attribute *acd10_attrs[] = {
> > +	&iio_dev_attr_serialnumber.dev_attr.attr,
> > +	NULL,
> 
> No trailing comma on a terminating entry like this.
> Nothing can come after it, so let us not make it easy for anyone to
> make a mistake and add something there!

Fixed.

Regards,
Akhilesh


