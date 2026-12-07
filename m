Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604344;
	b=AeRY6vzyYFUweLXen+X2qm45WU1zEsF9ICixOe8g8VzUuViX3u294P1BBeUtGkrJvyzS
	 jyzVC1l9JL6kKj2gk/YpJvfCU715SoqTQQHZH9Q/0uy2sadENQReXr0Uzjr0+43wcBBcW
	 nUzUmIKTtRTIR5O+UjvVL87r9yRtQudNtR2uGQBFsbWOk71+bzyf4w3yBGuFjZb3poJCG
	 s3+eFZL5mXQW0EWgsZGI/axireKYEm3GQxuy3o8xM28WWZ7wXSvESXGfg4cRc7kpad0qm
	 ug2SZe3emt3rVvhCTfx50zZCdG8SoLBYR0xx0/glPIbElGcC+urxV0OaUO8ztarRV9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604344;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r1rfj8AsA6UnbfZFPjI1ZKM3v74ewQwnc0OkaMHsGdw=;
	b=OLiX0LesJ4kxRdE6CrYyGGhATJVHJkxFBipifdpNff8+1MC38nqVD2S5uiuXm/B7w8X2
	 w62tsjVJBN0l484MYXZOScKySPZnA1uB73VDEY6MB8Q7fSibOVD66NdXijxwikKtGCJpU
	 22eFInefDsPeb2YrHSGRpejAX5mTiEqRaatKWS1jFktN1+ZpxL5LwDk4mo/f8bYs62gZO
	 mXwqbSljGAT3MaQ7bjZ9UuVavpd+5mDrNqOXEKZ8ttaubZgUAhzjDK8MrUAjOQHqUYc4S
	 DY1oNdhRxuAZMXwuc8zfLBjN79SRGe50VeY97VNKb2iVY8redvVKDrRDrGG2gOYnZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNsrzdjk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F8B606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 00:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNsrzdjk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7723C1F00936;
	Mon,  7 Dec 2026 00:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796604344;
	bh=r1rfj8AsA6UnbfZFPjI1ZKM3v74ewQwnc0OkaMHsGdw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dNsrzdjkPHudcNd5D7jANwBBRpW8BTfBc2N7H5nYRtaVKc/1EOuNFNfvEL2uigPSv
	 VzYo2qJlD+UG5H5xxGjDDRCG5EdTmUvVhu5FlcLFn/D44Uff1ZxtcbjRDhG58KhMU7
	 S6X6DnW6XjyQIUbwYR+bKwjL6eWHZmcXIgPbwbvtt0KIHW4BLoTRXel9gVxBGBZtOa
	 WLB0wHu+R6Zknl/0iBz58b/9IcHqgzxMlQq0LkKtzxd/Pen8HCVAgVqW07HagyKAcx
	 i7+nTIZM/5fZe2CH/eLxMKunJ0ixzGkEH23h9E9LGoFVGl8phPiLR0cFvvoQF0wwHy
	 f6kji87d+n9QA==
Date: Mon, 7 Dec 2026 00:45:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Tomislav Denis
 <tomislav.denis@avl.com>, Matt Ranostay <mranostay@gmail.com>, Abhash Jha
 <abhashkumarjha123@gmail.com>, Petre Rodan <petre.rodan@subdimension.ro>,
 =?UTF-8?B?TcOlcnRlbg==?= Lindahl <martenli@axis.com>, Dan Murphy
 <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, Tomas Melin
 <tomas.melin@vaisala.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Lars-Peter Clausen <lars@metafoo.de>,
 Leonard Crestez <cdleonard@gmail.com>, Peter Meerwald-Stadler
 <pmeerw@pmeerw.net>, Dixit Parmar <dixitparmar19@gmail.com>, Matti
 Vaittinen <mazziesaccount@gmail.com>, Stepan Ionichev
 <sozdayvek@gmail.com>, Srinivas Pandruvada
 <srinivas.pandruvada@linux.intel.com>, Joachim Eastwood
 <manabian@gmail.com>, Tiberiu Breana <tiberiu.a.breana@intel.com>, Maxwell
 Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, Alison
 Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>,
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org,
 linux@analog.com, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH 13/25] iio: magnetometer: als31300: print the regmap
 error code on read failure
Message-ID: <20261207004536.650a1805@jic23-hlaptop>
In-Reply-To: <7b1a9032-3749-4d3f-b795-3fb27207002c@linaro.org>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
	<20261129-messing-fixes3323-v1-13-f01aa73aa628@oss.qualcomm.com>
	<7b1a9032-3749-4d3f-b795-3fb27207002c@linaro.org>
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

On Mon, 30 Nov 2026 09:38:37 +0100
Neil Armstrong <neil.armstrong@linaro.org> wrote:

> On 11/29/26 22:06, Jonathan Cameron wrote:
> > From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> > 
> > The error is stored in err not ret so currently missleading value is
> > included in the error message.
> > 
> > Fixes: 3c9b6fd74188 ("iio: magnetometer: add Allegro MicroSystems ALS31300 3-D Linear Hall Effect driver")
> > Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> > 
> > ---
> > Not marked for stable given trivial nature of result.
> > LLM found during prep of a larger series.
> > ---
> >   drivers/iio/magnetometer/als31300.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/iio/magnetometer/als31300.c b/drivers/iio/magnetometer/als31300.c
> > index 2a2677428ed5..038d4d3ab827 100644
> > --- a/drivers/iio/magnetometer/als31300.c
> > +++ b/drivers/iio/magnetometer/als31300.c
> > @@ -129,7 +129,7 @@ static int als31300_get_measure(struct als31300_data *data,
> >   
> >   	/* Bail out on regmap_bulk_read() error */
> >   	if (err) {
> > -		dev_err(data->dev, "read data failed, error %d\n", ret);
> > +		dev_err(data->dev, "read data failed, error %d\n", err);
> >   		ret = err;
> >   		goto out;
> >   	}
> >   
> 
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks.  I'll nibble away as these get review given they are all
rather disconnected. Applied to the testing branch of iio.git.

Thanks,

Jonathan

> 
> Thanks,
> Neil
> 

