Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737636;
	b=1XDf9o/U7sglsSvx453WwUp4vAzJy73qoNQfmpv6ivl6XbeNn5cB5QMPkNyQRihJsU3x
	 UdDdqIEFfLFrXh9/T8/eegaap7zDiGwVbGkfx2Amyd0TtnzZVzrhCyKqZv2gZA6CZ3kBv
	 iagibv5w6zeN3gCnzEpGeLyOXsvOjszdLxQonBBbITRQ4x+7zXBr7DlGxpwOZ9fFWGbn3
	 neQgGFPpE+roqVpwmHvErDkPmwFDomysZ9bvmI+ree3QUe+r6drvk18AzAnTEbedmE3yP
	 IROMpCYmQDKsuaOqyxFliRRsJAK/O9gUb7fBOMgD6F/wQgTjLSLbgvRtdk+p9MRlRow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737636;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qx6WIzYAnzA02VhtUj7kz9yhFJRI8EtllqWnwDzbjTg=;
	b=vcgka+TOZBnao5sIHK4YkcksHtZlUUksY52tunA/BdnT0Bb7MVPcnlNble+uHcOy5s6I
	 71eF42O84QcH9AiyhaFICWi8u9mBj8GRI9ZjkYO+H+MXnl71dgJJPPZw8JbPmi7GgcIK5
	 /gkRDnzxHTgT8iVbDWy+g+yQYNu5oBHFETxl2raZRzNo74r2Wqlo5lATWLEQFhFOurgd2
	 aTpRka6yLTvnZ7wC3eM7kvq0fpqtGLGppeNLTb9AYARwjnd1rjndFHrZvhRssRjqqgfpE
	 Ibp+LteWurOhVj3Zez5f9CdzGG7OYDu1UdZqlQvbywxJdH9oxLV6zPnWTeB4PA93NEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuCNkT6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E94E606A31F;
	Thu, 31 Dec 2026 17:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuCNkT6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA6461F000C4;
	Thu, 31 Dec 2026 17:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737636;
	bh=Qx6WIzYAnzA02VhtUj7kz9yhFJRI8EtllqWnwDzbjTg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CuCNkT6dVBSufjYHtafaDJpMlpLaPSjQfSvQOFomPypBd2TK0K5SzrmdRfwh8j+4+
	 FY+/W2LhJEmZB6s2vfHWsnHVK0xVBglkPPyidnJ9SvLC4pqGS1qY5vT3NN7C4NjxJP
	 1aMLVVrhMlBvXVeYOskwQM7AztFZ34+5GZIJBZ2ANlqxXZRLhW1+5iCxBBmIMmzWU3
	 zqKt8OEjm73xfyINrMgGivBrcTy4L1QsxW+SzNBvX+5roUFkb/nPp3AlfMoBjcRSMx
	 uXXst5weaDK4cGgJa4Bhz5np6m8q2I+WE/0NU8FX4n2vQu+XatteODSPfCEQSyUalk
	 Jpz2WzCzWiBJw==
Date: Thu, 31 Dec 2026 17:20:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Joshua Crofts <crofts@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 2/2] iio: trigger: loop: fix use-after-free on
 configfs removal
Message-ID: <20261231172027.6e2e9bb8@jic23-hlaptop>
In-Reply-To: <20261230094546.1519645-1-0xbeac@gmail.com>
References: <20261230062749.1388607-1-0xbeac@gmail.com>
	<20261230062749.1388607-3-0xbeac@gmail.com>
	<347d97d3-6658-4c67-9b33-d7072307d9e9@kernel.org>
	<20261230094546.1519645-1-0xbeac@gmail.com>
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

On Wed, 30 Dec 2026 17:45:46 +0800
Yuansheng Yang <0xbeac@gmail.com> wrote:

> On Wed, Dec 30, 2026 at 09:13:18AM +0100, Joshua Crofts wrote:
> > On 30-Dec-26 7:27, Yuansheng Yang wrote:  
> > >  static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
> > >  {
> > > -	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
> > > +	struct iio_loop_info *loop_trig;
> > > +	struct task_struct *task;
> > > +
> > > +	guard(mutex)(&iio_loop_lock);
> > >
> > > +	loop_trig = iio_trigger_get_drvdata(trig);
> > >  	if (state) {
> > > -		loop_trig->task = kthread_run(iio_loop_thread,
> > > -					      trig, trig->name);
> > > -		if (IS_ERR(loop_trig->task)) {
> > > +		if (!loop_trig)
> > > +			return -ENODEV;  
> >
> > -ENODATA is better.  
> 
> Thanks for the review. I used -ENODEV because a NULL drvdata here only
> means the loop trigger has already been removed via configfs, which
> matches how the IIO core reports access after unregistration
> (indio_dev->info == NULL -> -ENODEV), whereas -ENODATA is usually for
> missing match data or unavailable readings. I'm happy to switch if
> Jonathan prefers -ENODATA, either in v5 or when applying.
> 
Yeah in this case it is removal of device, so -ENODEV wins out for me
as well.

this patch looks good to me.

thanks,

Jonathan

> Thanks,
> Yuansheng

