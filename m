Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300816;
	b=MctKdLCpzZEo2uINA6JyoZwyTprcaTikLJVQxEbB63m7cl1oEBzm0a/Wwa4YAx7P/HaK
	 F+D5iqwPr330PHTbDAUDIXxwUtkt0xlTepXyTqykTq4i5Y/SXByBZQoZSttpwBtaATnrs
	 z+HcWZYB0o8hQoJUyk4p0We4fCNRpdyJA0DjnfcAIIekBFwdXSWCMU1HAWmVULZy72323
	 7McSlVgGa6J7LqaPJoKr0dZX9WJVg/ukuAYGLVyxZad+vzd3Rm5JLQu27AkW2Z+JBJH0e
	 oLNUfpMp30NB9lB7TzyfN9B5AU3LcKRcilmUV5ns5v6lzIfpwlelfxy2pShh35QEZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300816;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=OT+qm3Xx/hnYIvBQNNRIu5a8zZXlLhL1BEUByjm1dmw=;
	b=HySxbCHdBwHLJn9DDv23PL7gKTorlW5T/BbKRMhOdPDh+N4LNdudZDll+AhBqCBBWftD
	 rC/KBsCYOE8vIDBW44G1VyoqtMbmfYMLG3wtquqPy6uUOKE9uBjy3WkLkpafNqZ4JIOSj
	 xk2KyBKpJgpfmWr8eYw3sr03XnuhoaUfb1vWoFkDNq9qh9P+I9fu+/jmgvR3sDcAYA0oN
	 s3WMLDvbajGStc2NYiyyUVFl+8JrsVPuvvifFulxoKZweFn0JQRBymZ9qYt80+CMfLGsy
	 0BUqNZDdm1B8SgpGMqBd3n1BjwX1OWuYdlFF/HJ314Is4glstjiQkQoxKlBF42pKDdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GJI9igxd;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B131606A32F;
	Thu,  3 Dec 2026 12:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B131606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GJI9igxd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796300817; x=1827836817;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=OT+qm3Xx/hnYIvBQNNRIu5a8zZXlLhL1BEUByjm1dmw=;
  b=GJI9igxdaM/OE84nIQ0zfh4nfN6ANYzAY9ZyPvxLSX7umtuWVPwm0CpW
   07ZU6b3JcC+/+gia5IAwuGgTYRNhkxveZb7TySfHC6cgxMr+gbW25muai
   gETUdkEnHsHuny6fvHDvGwLS4KyKz4IlfoP6TovBt8152o8zzzBXBhGI5
   N/hfGkD43YaMrFlH0WfxmpsJbAM5Vng0Mr1WyEOQ02Di9skgMTJxc/Gsx
   EVtwsoppTJZ4IOKnRndLR7FuoyqABJ5ylUkTtQlftGAgK4qWjNK8A94cL
   D6vvhEZna+sX4hwI+I3EE2YodWw6/SQF3MGrDAiML7IwlwPCGPVXIleri
   w==;
X-CSE-ConnectionGUID: Kh1xg3G5Q+2PD2nsDzaUWg==
X-CSE-MsgGUID: lnFYjWPLQ8GopS7eRUzMLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5146158"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5146158"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:26:00 -0800
X-CSE-ConnectionGUID: SQFfq1mYTLu23cTJk5dlvQ==
X-CSE-MsgGUID: AG7bdCsqRAOC10RxFk5OtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15464639"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:25:55 -0800
Date: Thu, 3 Dec 2026 14:25:52 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>, Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
Message-ID: <axFf0BwAZAcU1mai@ashevche-desk.local>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
 <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
 <axFUz_LkQH-VHc8N@ashevche-desk.local>
 <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 01:01:13PM +0100, Miguel Ojeda wrote:
> On Thu, Dec 3, 2026 at 12:39 PM Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> >
> > IIRC Linus T. is grumpy about unreferred links (links that are need to be
> > clicked and time potentially wasted to understand why the commit message
> > contains them).
> 
> I didn't understand Linus' emails back then to say we shouldn't have
> unreferred links at all anymore and thus to have to put extra
> sentences in the commit. From what I recall, it was about having Links
> that do not add information (in particular about the msgid ones
> because they could be located in other ways), and the one here in the
> patch does add context.
> 
> In any case, it is not really unreferred here -- if I see Link after
> Suggested-by, then I usually understand it is the Link to the
> suggestion, just like a Link after Reported-by is about the report.

I don't. To me odd Link tags give no such a connection you have.
As an independent reader I can't see it at all.

> But, yeah, the order should be swapped.

Doesn't matter. Link tag is often added by `b4` in order to find the mail in
the archives. That kind of Link is unreferred (as it refers to the message
itself) and I understand all of those as this one. Which becomes especially
confusing when there are more than a single odd Link tag...

> And, of course, links should be referred when possible, i.e. I am not
> saying we shouldn't add references like [1] -- I try to do that all
> the time, but I don't see why we would want to add sentences to many
> commits just to re-state what the tags already say...
> 
> > Yes, it can, but there is an assumption that any Suggested-by has to be
> > accompanied with Acked-by (or Reviewed-by) the person who suggested something.
> 
> Not that I am aware of, i.e. someone can suggest something, and then
> someone else implement it, and then a maintainer applies it.

Strange. If you, for example, create a patch based on my mail and add my
Suggestion it's kinda common sense that I may or may not Ack this, right?
So, unacknowledged Suggested-by:s are meaningless.

-- 
With Best Regards,
Andy Shevchenko


