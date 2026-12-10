Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870088;
	b=HcOONLiiIO7qY47tb7PkOORjjpHwRsz77foIuKx+AwgzCcC6x7Sl/GtJdvPynd9pl80/
	 JakexFzuxIiPZx+xMcmPqdagh3Mafc4NsgaXCYtp0kXY+HdxZ2fHRu912frDw94Zlij/X
	 KhnzdlKNeiEcrF4hmTAJKLW82IER5xSMlLdYtFEss9PCt9UdSXZ8n+wB8D5xAWr8MYJva
	 GdRAw3BVnPMJyrtLjlqG0vMu9ZxnDUECSe6A6KuYsw8F+S7fHxO2XCSerC2qxwJaqCiAT
	 Hor0auPr0Eaa1TJ9F3kmcvfK1J1BlXhfXt2Sng93qhlhEW5y74uaWg3rW9bNBkbYSIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870088;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j2fK1r0J39O5OKoytioiTSD0cX0/JRcLC1+pFmf62pQ=;
	b=hErCMK6Hq1QZaL4Ynz29xFqahqpj6VMkZjOvZEehOr74X2cy5qRcdokhVWPrONbLWMWx
	 +TtdsnMgY8bu8JBRbeKqqredsiEC/PpL9c07rKBhDDan3r+hdi1v8KMKJ41Zlb3CUQw3E
	 5pSwxpVirMlgXeC7OxgFNbVSFtrdJKpUpmgLOHfYuYHIMaoJOX41of5NY2pfpZW6XdxlK
	 w//+7gKuc/4GEqJAvMCaSZipB08Y/M1+hOfVWH7atsI1EMvdyW47PzY3aprXsgEUiIylT
	 yQJAxzAw8LHx/cNJ/i+/fkKCqnya+F5ga3EJG+92yuW12hHurHyhJfgZd/6IdwcI5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kuj7pj3j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57ECA606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 02:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kuj7pj3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E883F1F00936;
	Thu, 10 Dec 2026 02:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870088;
	bh=j2fK1r0J39O5OKoytioiTSD0cX0/JRcLC1+pFmf62pQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Kuj7pj3j89OsZjyBavb2wi/O6z5GI56igo5hAB2Eflk6rLxr6U//QnqU5bnR9mg6v
	 BcRqbnMBcWNh8qeAJcPv4JN/clvNOjDi96eLxu45NNWUFpZ9zoVhRuFxI0EsT+YHtH
	 vbI2/6Q8ppFFIXVKru5DvU8fh6/A25yZku24Bjisr5fCdu5ZCQXOMTMJ2RBy/7JPOp
	 PPEOeH14fq0W4uCVa5C9J/wPyvuYJ6akV/YnnGiBlZR4FwgCZZnvRVmnmExgIuLsSm
	 j0KFCnmZr+wCDLAfaQrdmkwI98brvo0NeRWKL11SVfbFsGV99U6UtK5vVydug0RtmK
	 U89SLJoaZbeZg==
Date: Thu, 10 Dec 2026 02:34:43 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: He Xin <hexin@hexin.host>, linux-iio@vger.kernel.org, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 1/2] iio: accel: stk8ba50: support mount matrix
Message-ID: <20261210023443.23e18005@jic23-hlaptop>
In-Reply-To: <179681425682.7483.11312786095610339702.b4-review@b4>
References: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
	<20261209-stk8ba50-mm-v2-1-15588f022d0b@hexin.host>
	<179681425682.7483.11312786095610339702.b4-review@b4>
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

On Wed, 09 Dec 2026 17:04:16 +0600
Siratul Islam <siratul.islam@linux.dev> wrote:

> > The driver ignores the mount matrix described by the firmware, so the
> > orientation reported to userspace is wrong whenever the sensor is not
> > mounted axis-aligned with the display.
> > 
> > Read the matrix once the private data is allocated: try the ACPI "ROTM"
> > method first, fall back to the "mount-matrix" property (devicetree, or
> > _DSD on ACPI platforms), and expose the result through IIO_MOUNT_MATRIX().
> > 
> > Firmware shipped on the Phytium D3000M tablet describes the orientation in
> > _DSD "mount-matrix" instead of the pseudo standard ROTM method used on
> > other ACPI systems, so both forms are supported here.
> > 
> > Tested on that tablet, sensor mounted rotated 180 degrees about X: without
> > the patch in_accel_mount_matrix is absent, so iio-sensor-proxy falls back
> > to a udev/hwdb override; with it the matrix from _DSD is reported and the
> > orientation is correct.
> > 
> > Signed-off-by: He Xin <hexin@hexin.host>
> >  
> ...
> >  static int stk8ba50_probe(struct i2c_client *client)
> >  {
> > +	struct device *dev = &client->dev;  
> The convention is to have these in reverse xmastree order. Maybe
> Jonathan can fix it while applying if this is all the issue.

Whilst generally true, I'm not keen to introduce more churn just for that
and so for a change like this we do 'best effort'. I.e. new lines go
where they will result in minimal churn should a future patch rework
things to be fully reverse xmas tree.  This positioning is fine for that I think


> >  	int ret;
> >  	struct iio_dev *indio_dev;
> >  	struct stk8ba50_data *data;
> > @@ -395,6 +412,13 @@ static int stk8ba50_probe(struct i2c_client *client)
> >  		return -ENOMEM;
> >  
> >  	data = iio_priv(indio_dev);
> > +
> > +	if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
> > +		ret = iio_read_mount_matrix(dev, &data->orientation);
> > +		if (ret)
> > +			return ret;
> > +	}
> > +
> >  	data->client = client;
> >  	i2c_set_clientdata(client, indio_dev);
> >  	mutex_init(&data->lock);  
> 
> Besides that LGTM.
> 
> Reviewed-by: Siratul Islam <siratul.islam@linux.dev>
> 

