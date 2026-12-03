Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297943;
	b=fG/EV0vFRIJo3a3xb5d1/lcp82MZ5n3O+5OwDbLn0yn3SbXRJCFVuYWX2TtKf+gJ/PbR
	 3D4ZztGVx3vYdMf+cjI/jMyaRMuUYf36pNqtMKKOcf5LlzoHOWaC091cbJHeCRx5Zw0Y8
	 R60ICfZhtFJIjXP55cqDnM4LI/R1bk6ZE499z9eVOUYYqDT1RQo5eVDWuVvD68Zplsv9+
	 DC346mI4kqmpzqVxFTkgWiIPMfXyw8GmSjHKR8y8imAGz++A+kpKuug0aZTA7kMCQiBRi
	 paca9KWwMksdwFIj9UJ4WR3/iYkQTuS1g4pDdnORHGN/EkqlUtGIs3hVBAn/XIJmB8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297943;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=XGrI5r75Lk3m3C/6EVfzg1UUBYQPq0Tso42PKyM0gCE=;
	b=Pvt0++FnHIwk5qolpXYWKpO5faLy200WUOLA2DaYjqNcHzL1DAwADAlrlvLZVokLnz5O
	 T7Z93m601HruqrBCXruwEL5IA9wQv8PaIrR3vfqbnlBTRv6O8SSnZpinKd1KWvO1aau5Z
	 LvFmxn+ZidPsYtVXX5vUCZx7rHOo0uLOrxPhTfrUiIQ5AfJqNMNJ5duZRG/Hoofg6RKS8
	 ecXApKpD/36q/Dpfix6Yk6ukPMHJ7HGC9tKOVXD0yjT3uwoKaVfkcuUziQK9t3qO4WRln
	 vP9w4+DpnA9+pkDn+A8LXwfm6eHugdBMcYcHkhpbw19VCqzJ05uaPemB4ffZK+vbYdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OCH+xgzo;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35996606A322;
	Thu,  3 Dec 2026 11:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35996606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OCH+xgzo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796297944; x=1827833944;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=XGrI5r75Lk3m3C/6EVfzg1UUBYQPq0Tso42PKyM0gCE=;
  b=OCH+xgzo1U9CrnZZmGo358GvGeQfu3SG6DiMOvonKRUXqUaN/E4vylD1
   Df/aAxpCmi0GumSVKJGGv8TfoWU5dWe9AME/uw2pe80ZZeaf8fYn+2wjG
   qu5PPVAGlXKTAT2f3X+gu/0Rj41vyQ4b4JUycjl9IYb2k2PGaqF1kDhgx
   Q78EG4tXQJ/4orNTWKgmptO7uWUe0WCI0EnSlsgAzy0Z4YXa9q6P5Qj3A
   DEZbutvo1PfQjbzE8bdiijtJMcxXLglpsXG+DedDRLTuQyq6GFclx/mjQ
   fLZUGOar+H/P1ssfcPHZz1nM3ix7oQUHBmK4gJfn2lUN8bBQjZvF+ihv9
   A==;
X-CSE-ConnectionGUID: pj52WAzaQoOPg096p4OF0w==
X-CSE-MsgGUID: dyhTIz+OQEmzkh6S4FEWNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5226954"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5226954"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:39:03 -0800
X-CSE-ConnectionGUID: a9AzkrdlQ3qzp+4mVuawEA==
X-CSE-MsgGUID: 0BTMHHO/Tv6frRYWUm5uKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14342504"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:38:58 -0800
Date: Thu, 3 Dec 2026 13:38:55 +0200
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
Message-ID: <axFUz_LkQH-VHc8N@ashevche-desk.local>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
 <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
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
In-Reply-To: <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 12:23:55PM +0100, Miguel Ojeda wrote:
> On Thu, Dec 3, 2026 at 11:49 AM Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> >
> > Drop unreferred Link tag(s), if it's for Suggested-by, no need, it's implied
> > that it was Suggested. Moreover, since the mentioned person is in Cc list
> > they have to give a tag to confirm that.
> 
> I guess it is for the Suggested-by, which means the tags should be
> swapped, but having the Link for the Suggested-by is fine and we
> routinely do that. It is good to know where the suggestion came from
> and to understand if it matches what was actually suggested. And, in
> this one in particular, Danilo wrote some nice context and code there.

Nice, but if this is the case, we need a reference in the commit message text
like Link: $URL [1] and in the text "Danilo provided a context [1] bla-bla-bla".

IIRC Linus T. is grumpy about unreferred links (links that are need to be
clicked and time potentially wasted to understand why the commit message
contains them).

> Also, Suggested-by is allowed to be added without the person giving it
> explicitly (but, of course, one needs to be careful to get it right).

Yes, it can, but there is an assumption that any Suggested-by has to be
accompanied with Acked-by (or Reviewed-by) the person who suggested something.

-- 
With Best Regards,
Andy Shevchenko


