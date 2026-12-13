Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132881;
	b=kIoBwz6IJDt/xlMTzk6thPVfJJH+f8l3MXZdNmuVrkrzwFtgsmqgfb4H+IIVbPf5K2t8
	 Ia93CdltDlKrzw/ve5DyWms4NB7Ln07h2m58Blv0WHbxm2MtM1TPL46i8eNNOTYYJecFz
	 fp5raFyu6x32f4OYIqvSFHUVsCUiIoTwLlnbCxJDEyxDCskDTDB4xKr+mVTaeJpxAyW3p
	 oFyrYMuuHAfASsG3hpOu/k6wc7U+U2d3HottkzZOFDl6VTZHNmwHlhw9fU6C4yje84RnG
	 GgIEsl9SocqJDTwrLi29q5wsK0JEjB38bcSoJNCAtZwGQGbLlYMTdEH1ZU57Szq978w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132881;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IqJhJaD6w05VW/rD8YmAtxt01/ju8GAFub8eY5TAMoc=;
	b=njA37QKEHiC31JV0CTjc+wEJG4TErGzeDnEej8QEmSWrUHbdLuP7MHfF6HbOOL/sqM64
	 ztuVA9FW9lsioQg1LXoL++rEMrxLMLz6UE1aECEkT73LCgZPI7ubmhdLW4I3ttBz/KPiR
	 BKzJ8QvgY+fV4ZWihNe01GF0WO7LpgcMbU70HOBDXjLawLUP1cfJnm63NGbEKyu44q1/K
	 9J4jMZfws3vC8bPBKzxhnBKGb1MZivqIxRYGnpqZSJ2NWGPzWFCC+DBgPjA9aWDUylvC/
	 iqiWsuuycwG+SMc7CGs/BNj/BByoExr2qlolQ8P4H7ga8j+WJsgRpnzz3RY5NUt3DVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcwN9UXm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A936606A31D;
	Sun, 13 Dec 2026 03:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcwN9UXm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64CF1F01562;
	Sun, 13 Dec 2026 03:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797132881;
	bh=IqJhJaD6w05VW/rD8YmAtxt01/ju8GAFub8eY5TAMoc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QcwN9UXmFnlBLYqd6LsiD5pnBQDOkJe7uN0yy3xfOFvIevM+rEl82rSgjIclBH5PM
	 It3eMuwSwM5O6lRscBDOCFSR3U3udE/Jl47YWP4BnFB8pa4HjvFZon5y8MEHmHFYUA
	 hbxd9sOsNcE+VHXo3a2tTZf5RfXAQs6BIXLN7WJhUxzm+YkLr8BhV0HP0Y+mFVRSF1
	 T2WYEd3JRurGuGnME+lKzHTfPyW7ZuS3iWeYy00u1mCMBqhNOgkrCZNGG7uAbjckzd
	 VTBzNETIhNcWEksb0kpRqkLYDrzMYI4z8ytK6svXX4XcLOYS9RYigaL9p0CFotjnX3
	 kdfvkLe2Wf/TQ==
Date: Sun, 13 Dec 2026 03:34:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Akhilesh Patil <akhilesh.patil@linux.dev>, andy@kernel.org,
 krzk+dt@kernel.org, robh@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, conor+dt@kernel.org, joshua.crofts1@gmail.com,
 siratul.islam@linux.dev, maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
 akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261213033436.7be360fe@jic23-hlaptop>
In-Reply-To: <axwphVelkMnQDDK5@ashevche-desk.local>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
	<64775cd3c3b72d532c7029a840ecfbc652a6c162.1796958812.git.akhilesh.patil@linux.dev>
	<axwoSf5fnPYJHDlm@ashevche-desk.local>
	<axwphVelkMnQDDK5@ashevche-desk.local>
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

On Fri, 11 Dec 2026 18:49:09 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Fri, Dec 11, 2026 at 06:43:53PM +0200, Andy Shevchenko wrote:
> > On Fri, Dec 11, 2026 at 04:13:19AM +0000, Akhilesh Patil wrote:  
> 
> ...
> 
> > > +static int acd10_get_instrument_num(struct iio_dev *indio_dev)
> > > +{
> > > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > > +	struct device *dev = &indio_dev->dev;
> > > +	int ret;
> > > +
> > > +	guard(mutex)(&drv_state->lock);
> > > +
> > > +	ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_INS_NUM);
> > > +	if (ret)
> > > +		return ret;  
> >   
> > > +	memcpy(drv_state->inst_num, &drv_state->buf[ACD10_FRAME_DATA_START_IDX], 10);
> > > +	drv_state->inst_num[10] = '\0';
> > > +
> > > +	dev_dbg(dev, "Instrument number: %s\n", drv_state->inst_num);  
> > 
> > As Jonathan already pointed out, use %.10s.
> >   
> > > +	return 0;
> > > +}  
> 
> Ah, now I see what you have done with that. Why not use the same buf size as 10
> and use actually sizeof() instead of all these 10:s here and there?
> 
> So, it will be "%.*s", (int)sizeof(...), inst_num. You don't need to consider
> it as a NUL-terminated string at all.
> 
Ah. I missed the second use.  Why is the inst_num size 16 in the first place?


