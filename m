Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051200;
	b=DblYVt2Mu7NL1NMRhImsq0g8aXQ5UPPwKDkNMOIaxBWE94w7bzLneE6xwWFhiDb8ZMKy
	 LUhWuVdliOXZMCDY4BeILT1yQIuv82uw/BwldBn6LBGBo3sbGO+51t2Y+K7xR10fZQAJT
	 MkoVyUILm9pkHaunuoNWIolDi3VZZVVnIqfHvqyPf2jEhoNKR8sIH0EKseKwiBAvxVLDc
	 ilupFmIVY/IK8AaItn7PHTq6YxyON1H75BvAb0EFrejNs4scFGHGD/fjSTtf0/nj8QPIW
	 2zpOQ1IfemTa95ohI9oxDEJlTL0NTj7ke+Pd7z3d5nrgjXyttXrsI5bvH6R4dfvG3CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051200;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uQibzrAz3iaIScrT0/BGEypgdN3Xatq9GYg/Onsn2Ww=;
	b=N5dOvuqDqMWErDuq5MRGCw9aeGdBDA7pusK1sepK2FIAWtgklUSHr8rf2J4bHUtVI7oZ
	 ZP0NCMfyVVG05NHF8zWLZssFUIaU8y0Tg7ISWz5T3ypeVJvN9vWgfPUh3x7JzQHd30srX
	 9jLJUgw2NBXaEuyqbhfcE7Aelc77CzSUhrQDGawX+pqg2sdfGQNxrlthRps/dR3qQRhuF
	 dY+x7Ti9V1LvnXM6XB7VVxyrMry0o1oyCymcjw0YQup91t1ywXIFGtdeOv+igqLS4EqTR
	 cWazAaqk4BG+fp0UmN3TGJ3Qkf2B+pg2WM6KdLyL+XaSyFVsrQMqvUgxll69wtnKrEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW94IY0l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DBC606A685;
	Wed, 23 Dec 2026 18:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW94IY0l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C323B1F000D9;
	Wed, 23 Dec 2026 18:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051199;
	bh=uQibzrAz3iaIScrT0/BGEypgdN3Xatq9GYg/Onsn2Ww=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MW94IY0lCx4SRcIz2XIGmWVYA1EOf0M1pCXd5+dUsj0J+NrVguR5E6+mX1H8nQTVj
	 Di3/GfdD4VHPtou9VGlTXu1+yeyMVkl+BtAIbCJeEsTSDGZnurKpWagbexESRhJY5V
	 PBmuLQWNSYAB8Hx6vNR2YI96X/q/wfhW70D5fu282+NZCHnZHcaYjDiZqm4/tXYwsQ
	 fxYIOZ4fEJs40DCI1fuoiSmpttH3eqZnmDzCFoY+2AMB6BWxwg/6XITpWBgLWX3Iab
	 zvafP4PMl/DxkZE1ASSYrAHTsz8e468zhz/6RPZ5id6ILwPd5kP39jtzl/47xwNgJZ
	 hoO6cuaUSkUDw==
Date: Wed, 23 Dec 2026 18:39:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Bin Luo <luob87709@gmail.com>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: buffer: protect iio_buffer_flush_hwfifo() with
 info_exist_lock
Message-ID: <20261223183951.4fabba2e@jic23-hlaptop>
In-Reply-To: <20261223162608.80b76439f7e0fe60@analog.com>
References: <20261222111101.389-1-luob87709@gmail.com>
	<20261223162608.80b76439f7e0fe60@analog.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 23 Dec 2026 16:26:08 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Tue, 22 Dec 2026 19:11:01 +0800, Bin Luo wrote:
> > From: Bin Luo <luob87709@gmail.com>
> >
> > iio_device_unregister() disables all buffers and sets indio_dev->info to
> > NULL under iio_dev_opaque->info_exist_lock so that open file descriptors
> > cannot invoke driver callbacks after device removal.
> >
> > However, iio_buffer_read() calls iio_buffer_ready() ->
> > iio_buffer_flush_hwfifo() without holding info_exist_lock. Even though
> > iio_buffer_ready() performs a lockless check on indio_dev->info and
> > iio_buffer_is_active(buf), a concurrent iio_device_unregister() can cle=
ar
> > indio_dev->info right before iio_buffer_flush_hwfifo() dereferences
> > indio_dev->info->hwfifo_flush_to_buffer: =20
>=20
> Unfortunately I don't think this is fixing the real problem here. We are
> just putting a bandaid in one place. Not sure if people remembers but I
> have raised the problem we have with buffering and the info lock a
> couple of times. What we have now is surely not thread safe given that
> we do no locking and just do a read on the pointer. But my complains
> were pure code observation and I never had the time (and the will tbh)
> to spend sometime in trying some reproducers. I have it in my todo list
> though and now with AI reproducers should come cheap.
>=20
> Basically the complete iio_buffer_read/write() sequence needs to be prote=
cted
> in order to have some sanity. Now we might not want to go all the way
> down with a mutex given these are fastpaths (though not sure if the
> contention would be really problematic - maybe with real multi buffer
> scenarios) so the only thing that makes sense to me would be to gradually
> replace the info lock with (or have them both) srcu. So readers of
> the protected pointer would not contend and the only contention point
> would be when unregistering when syncing is needed (which is really not a=
 problem).
>=20

I'm not sure we need to go that far but that sort of approach may end up
simpler than current (as it turns out buggy) solution.  The intended flow h=
ere
is that we never kill off buffers until we've kicked out any waiters (and t=
hey've
close the chrdevs) and cut off any new readers, but indeed this callback is=
 a
hole.  I think we added this after Lars did a bunch of work on these paths
many years ago and missed this problem at point of introduction of the call.
SRCU is another solution to same problem.

Basic solution is meant to work as we take the exist lock, knock out iio_in=
fo
(which stops new entrants) and call iio_buffer_wakeup_poll() to cause infli=
ght
readers to start dropping out.  Then reference counting on the buffers shou=
ld
keep everything around until they all exit.

This particular corner breaks that because the callback is on the device
rather than buffer related.

Now the other way around (so output buffers) may be a whole different probl=
em
and one I've looked at a lot less.

So I think this fix is valid. In normal buffered operation nothing much else
should be taking the exist_lock so I think we won't have a performance prob=
lem
on the hwfifo equipped devices and this only occurs in a path where we need
to poke the hwfifo for additional data. Assuming the userspace interface
is requesting reads of the hwfifo watermarks size that may hardly happen
(gets complex if there are missmatches in watermarks)

That is not to say there isn't a better way to do the whole thing!
Technology and best practice moves on over time and sometimes it takes a wh=
ile
to catch up.  I'm not sure it would be my priority to rework given the
mass of other stuff going on at the moment and general review backlog, but
Nuno if you want to take a look go ahead!


Jonathan

> - Nuno S=C3=A1
>=20
> >
> >   KASAN: null-ptr-deref in range [0x00000000000000a0-0x00000000000000a7]
> >   RIP: 0010:iio_buffer_ready+0x1e2/0x2b0
> >   Call Trace:
> >    iio_buffer_read+0x2ec/0x6c0
> >    vfs_read+0x16e/0xb70
> >    ksys_read+0xf4/0x1c0
> >
> > For drivers that implement .hwfifo_flush_to_buffer, the same race also
> > allows the callback to run concurrently with buffer disable or after
> > iio_device_unregister() has returned and driver teardown has proceeded.
> >
> > Serialize iio_buffer_flush_hwfifo() with info_exist_lock, checking that
> > indio_dev->info and its hwfifo_flush_to_buffer callback are still prese=
nt
> > and that the buffer is still active under the lock.
> >
> > iio_buffer_flush_hwfifo() is only reached from iio_buffer_read() in pro=
cess
> > context with no locks held (iio_buffer_poll() passes to_flush =3D 0 and=
 never
> > calls it), and driver hwfifo_flush_to_buffer callbacks only take
> > driver-private locks already nested under info_exist_lock.
> >
> > Fixes: f4f4673b7535 ("iio: add support for hardware fifo")
> > Fixes: c6f67a1f55a7 ("iio: allow userspace to flush the hwfifo with non=
-blocking reads")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Bin Luo <luob87709@gmail.com>
> > ---
> >  drivers/iio/industrialio-buffer.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/iio/industrialio-buffer.c b/drivers/iio/industrial=
io-buffer.c
> > index 4294101..1a5277f 100644
> > --- a/drivers/iio/industrialio-buffer.c
> > +++ b/drivers/iio/industrialio-buffer.c
> > @@ -82,9 +82,15 @@ static size_t iio_buffer_data_available(struct iio_b=
uffer *buf)
> >  static int iio_buffer_flush_hwfifo(struct iio_dev *indio_dev,
> >  				   struct iio_buffer *buf, size_t required)
> >  {
> > -	if (!indio_dev->info->hwfifo_flush_to_buffer)
> > +	struct iio_dev_opaque *iio_dev_opaque =3D to_iio_dev_opaque(indio_dev=
);
> > +
> > +	guard(mutex)(&iio_dev_opaque->info_exist_lock);
> > +	if (!indio_dev->info || !indio_dev->info->hwfifo_flush_to_buffer)
> >  		return -ENODEV;
> > =20
> > +	if (!iio_buffer_is_active(buf))
> > +		return 0;
> > +
> >  	return indio_dev->info->hwfifo_flush_to_buffer(indio_dev, required);
> >  }
> > =20
> > --=20
> > 2.43.0 =20
>=20

