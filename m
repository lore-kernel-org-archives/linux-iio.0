Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866846;
	b=SbW/VZbmS3flF3CXzuAi4Pt3Q+rxr5m9Og6N+VR7A3WzX4ri2UvDJAY3+0vxk6IK6er8
	 PEWTCjOm2Lp8BMLYuo/C9wQQUBR+lIHMRJpyeYR9JgPsACeTApXARLIDChp28fUgoPoSK
	 3l/kh6BtUUm7gw9QrzH2N0BTViiokjeXtk86pjJ2v/SWmfVY502rMnO6b8YDmU9HUFObU
	 kWFKKQzqdj0MBYOmNsYPRR6SmZ1mneUSF8odP6DgV/qlDbMyxyENX6+STYp6O09UWM6I/
	 OVWSSP+SD4PusaKggVOGIFjASVYp41MBhZTE9wgf/+jZU/oyy3EJt87KqO2kHOg3Uyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866846;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G1+j0nS31mU8JSfGkMjN/sCicyyzaWLlzmqJ1zYCVIA=;
	b=DmgbJIV3LavKD/ElLAu5W2um3UM9kD9JDvaU7oMKvCOlu8ZTHeDYXBuBrTF5zIc/WUO5
	 YDMSalZHeRuDiAd+DxYrjepyyLLCIVzt2v4kzILHn7AqGH/K+41wsSzauy2aE1Ug4Ftoj
	 IHJJC0P/+xTVOKUkNC/6KHJEFEm54eujtw60AKWpoMNGjAUKiOXml2SMTVqhK3ArYJ+jS
	 herX/rpnnU7gYpeMwqNufZ9X0CWptWKmKv9JJbMeY9HnXMn1aJbfUphY2XN3uJcQW3mU0
	 fs05d3O+qVADKc3nyMlmE8gScE1xb/NBDe1C6Fm+b1nlYsIChZRlferJ8QEgSlFCm2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1r751dL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA68A606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 01:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1r751dL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6031F0092B;
	Thu, 10 Dec 2026 01:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866846;
	bh=G1+j0nS31mU8JSfGkMjN/sCicyyzaWLlzmqJ1zYCVIA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=I1r751dL6nDLx5NGBhAhMlnb5HTzaf4QqtNW3ZN3j4go/TARsQJnLO1mQCwvE2NgF
	 F8B7QJgBaB9d48hb8I6I/XMBpznP5lnx3p3xw+mUjB9avbBidvsNt3rchfTRX9WJ/0
	 jHSN4vw1/wxeTq+yzHmT1jvZJMoZzKpjytHT+M1YvmrZs4NDJp5iiY9zHdrzfHkVHu
	 oN/Gv+GgZpbQ/SCYl33JvcwHvhXh+lINtblTm6TRYJB2xcAsKI557mmPST2doZ9KRq
	 lg2mSw54TmyO0tur7UkcqMrIYmgcML78ozpbUJChecUDL7cbBTzB8VlHYXqHaE7y9h
	 H+8+5UqfanLYg==
Date: Thu, 10 Dec 2026 01:40:41 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, William Breathitt Gray <wbg@kernel.org>
Subject: Re: [PATCH] iio: MAINTAINERS: Drop redundant iio list from drivers
Message-ID: <20261210014041.0829e6c8@jic23-hlaptop>
In-Reply-To: <axfA0uZPKyMTlCVw@ashevche-desk.local>
References: <20261207024606.472344-2-krzysztof.kozlowski@oss.qualcomm.com>
	<20261208005712.666df8f1@jic23-hlaptop>
	<axfA0uZPKyMTlCVw@ashevche-desk.local>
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

On Tue, 8 Dec 2026 10:33:22 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Tue, Dec 08, 2026 at 12:57:12AM +0000, Jonathan Cameron wrote:
> > On Mon,  7 Dec 2026 03:46:06 +0100
> > Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com> wrote:
> >   
> > > Individual driver maintainer entries (not subsystem) do not need to
> > > repeat the generic subsystem mailing lists in "L:", because
> > > get_maintainers.pl will get them from the subsystem entry. They only
> > > need to mention additional lists, e.g. SoC-specific ones, or list the
> > > IIO if it includes any file pattern not matched by IIO subsystem entry,
> > > like driver-specific Documentation/ABI/ files.  
> > 
> > I think the gap here is
> > 
> > Documentation/ABI/testings/debugfs-iio*
> > 
> > The other entries in the main IIO file should get all the other ABI files.
> > 
> > With that in mind, how about this diff as a tweak?
> > Some of these are new this cycle :(  
> 
> ...
> 
> >  T:     git git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git
> >  F:     Documentation/ABI/testing/configfs-iio*
> >  F:     Documentation/ABI/testing/sysfs-bus-iio*
> > +F:     Documentation/ABI/testing/debugfs-iio*  
> 
> Obviously it should go one line up.
Alphabetical order was never my speciality!

Thanks

J

> 
> >  F:     Documentation/devicetree/bindings/iio/
> >  F:     Documentation/driver-api/iio/
> >  F:     Documentation/iio/  
> 

