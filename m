Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480461;
	b=yNobcKUCva+UopJvjDhmr3ZtOfMYA3GVLXHE/0pb52S6v/Ypq56HQ38oo5cFX3fIltu7
	 et1f8WAHWsm4GfBqwu0r8Gcu/28uXDmTbm/WzpYveXVYq/WI8+OpLWyN9/8iT63CPncW9
	 uctTPoxkXhTaHLdwugvGOvi0Rv+f71hfd68/24Ci70cGkhrv27knudlYaShf453KELYbQ
	 niZrYc+SOHi/7OJUbhkEk8JbDSK3eXFByDfyyiWP4TEazVwNRPE0a5xVI304xLZbB0mtW
	 9aPI/L5HckIUgLO3XVZu5npczIN3A3yYtmdxnAhI5M2JqIDilBGyd/yveFVX7IkpAfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480461;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZbulO+rXEEDZTGL/fnobzVflFaoCjlTgpOZu5f5tg8E=;
	b=Jb1Gy1dZpJKat61MonVM12gT+rS3NWMRLwfcKgUWUUBBgIxd9Tl96c3UKf/5IXPucWbN
	 g+sayFzPW0QAaGJq5crraG02H8uyVmWZa908PvDbT0SZCYeEAL3rWJjOkeE12hDdhW2U4
	 zhhPGI6KhgtpZK3xGc3gFP0/HjD+Gcxz8IUYEDEyzGXssn5uxB/QPPvwfNws6yPQrziu9
	 hh6vHRW+34SP075fIT3CeAYfuHLWx0vQ9HMwr+0t5NbxwM+XFr/IQuwWI73GV8oScSFpo
	 NCZK8noPAs3eTCM+aihieD9CUW6mkTOnSqycctpk/ACTvuZWIEBK0ymTkowDLTWwDYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+B+VzFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC411606A31F;
	Mon, 28 Dec 2026 17:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+B+VzFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E42C1F000D9;
	Mon, 28 Dec 2026 17:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798480461;
	bh=ZbulO+rXEEDZTGL/fnobzVflFaoCjlTgpOZu5f5tg8E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=M+B+VzFdcHFiwL/sPnebR8lc7mlgm1xUrfJ23m4vT5FdPtl19MnHjdbjwXYD7U/qF
	 Tq8iemlTnXlL59oqZ29msEuJvRTLkyyl36urn/VTPbHf+c4OANYp2FhWCQB/V4zA7n
	 9wboginFFbz8A2WjUEb21Kd+jX1TWV3LsHyk99xy/N2yZ9oEFG+X7M/S6Z8W4GcJug
	 3wVLTG3UW1iE8QIhVkZm3JVJU66JV0gSQq3/2OA7AeOzoB2LfDq+0vrJ86tsMFBTMS
	 bJhjtcWgdfUjpXs+aEKH21INMcvdID0HVmSe2v/jaZz6JrMWxYv5AQNJBkkIgym0O3
	 wP6q7bducNN7w==
Date: Mon, 28 Dec 2026 17:54:12 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Varun Singh <varun.singh10011@gmail.com>
Cc: akhilesh.patil@linux.dev, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: pressure: adp810: Fix sign of pressure and
 temperature readings
Message-ID: <20261228175412.03b492ff@jic23-hlaptop>
In-Reply-To: <20261223171305.129cd276@jic23-hlaptop>
References: <20261223162908.5716-1-varun.singh10011@gmail.com>
	<20261223171305.129cd276@jic23-hlaptop>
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

On Wed, 23 Dec 2026 17:13:05 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Wed, 23 Dec 2026 21:59:08 +0530
> Varun Singh <varun.singh10011@gmail.com> wrote:
> 
> > The ADP810 is a differential pressure sensor that returns pressure and
> > temperature readings as signed 16-bit 2's complement values. But,
> > the driver reads them as unsigned values, causing negative readings to
> > appear as large positive numbers. For example, -10 Pa (raw -600) is
> > reported as 64936.
> > 
> > Sign-extend both readings to handle negative values correctly.
> > 
> > Tested using an emulated ADP810 on User-Mode Linux, not on real
> > hardware.
> > 
> > Fixes: bb578dd7a01e ("iio: pressure: adp810: Add driver for adp810 sensor")
> > Signed-off-by: Varun Singh <varun.singh10011@gmail.com>  
> Looks correct to me. Will leave it on list for now though to give Akhilesh
> time to take a look.
Applied. 

Thanks

Jonathan

> 
> Thanks,
> 
> Jonathan
> 
> > ---
> >  drivers/iio/pressure/adp810.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/iio/pressure/adp810.c b/drivers/iio/pressure/adp810.c
> > index 82aa433548d2..46eb215b74c2 100644
> > --- a/drivers/iio/pressure/adp810.c
> > +++ b/drivers/iio/pressure/adp810.c
> > @@ -8,6 +8,7 @@
> >   */
> >  
> >  #include <linux/array_size.h>
> > +#include <linux/bitops.h>
> >  #include <linux/cleanup.h>
> >  #include <linux/crc8.h>
> >  #include <linux/delay.h>
> > @@ -125,10 +126,10 @@ static int adp810_read_raw(struct iio_dev *indio_dev,
> >  	case IIO_CHAN_INFO_RAW:
> >  		switch (chan->type) {
> >  		case IIO_PRESSURE:
> > -			*val = get_unaligned_be16(&buf.dp);
> > +			*val = sign_extend32(get_unaligned_be16(&buf.dp), 15);
> >  			return IIO_VAL_INT;
> >  		case IIO_TEMP:
> > -			*val = get_unaligned_be16(&buf.tmp);
> > +			*val = sign_extend32(get_unaligned_be16(&buf.tmp), 15);
> >  			return IIO_VAL_INT;
> >  		default:
> >  			return -EINVAL;  
> 
> 

