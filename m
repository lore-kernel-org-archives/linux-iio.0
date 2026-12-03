Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315643;
	b=2EkX+OGc0cltus4GGWWqY8yVfL8pGw1CTCqpsnAkr3vClpcZnxAGVp6+oZ1xIUodgZBV
	 FEbhjDu1sMSepg7qLRe/vX1dqm7G7q6ZMtLRUyIsJdR4858t1yIQVJbM2V7RR3yuOdOdo
	 3g9myLLyEIK7DPycJUA1cufeuUkOU5aKfYiKs7TkzlQqgYTg5eVF+rNikCB36EGftVQkF
	 NvQyDCmmzypOSICG0eSPdvk/R+Ytnitqx3Ox2A1FKWAinUNBoO4QymnRXbkiQ8r8RdDwO
	 Zg6RR1nDW1kKkZGKkLmGhuKFDcYhrTDOAC8lk18RHtMamdziaFDYRvOffQ0In/QzQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315643;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=0WkzrOl10h2Ul//yq7mZLV/p7PlqoLyEQh5tD2DbYzY=;
	b=yg4aFnbl8I+19LoIJSWXKlIOeSrxsQpWVq67cMvCeQGG8jRgPJQ+XoIXY5+AY2L82AX9
	 BbOOS/kbuU4h4seLBURdOV1sVN3YZBPN1lPxQDxztMIKAGyH3F0MdS01VMFkzWWlq6QW7
	 KzP3bwV5lmkLOryOPt4B9gZSgwsXcGcoFgzSp+qeEX1pWlcw21Z9VI8B4DY76Y7MLn4q8
	 N0qhO6Js/+uzDGgTUq3C7QLkYZ1JtCALd/bVw/Y1VQnJN0hIeenuQtfb05xFDkaL2wfjF
	 OC8+o5jFcwzqQCWIpCIBkKltVHdYATVPIfgv2XMbkUs2jeccVzE9JpzthG9hDam9xtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V8Lxugrc;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11438606A322;
	Thu,  3 Dec 2026 16:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11438606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V8Lxugrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796315643; x=1827851643;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=0WkzrOl10h2Ul//yq7mZLV/p7PlqoLyEQh5tD2DbYzY=;
  b=V8Lxugrc3Fy00XEty3Z2wBQ+kh+Boqg62Nf1ssomAsdYlWjY4xhG9i6O
   D8myASnZlPyTBU4hXSBVkwfAV+cWxMuEnhkP3qNchPJeiPs4e5XYELl3F
   lbwIO299L2z9D6mPqubLu2GXRTA2OLfby+9cYhLTOAApuV1ugaIiio27T
   Wcue+HY7NQdoNzo4VC6bVJ6u/zPOtTHqRUOkFRGLmi38DPqTo9vzdy3dV
   FvkgVbBlULGi15A+6kQXPDdoOusDSbaLn4A+54rT/IWmqu4qmqNUXytg0
   uVpuQUwn4mVehHzsn/7KWoDNUVoQuH1QDEhgtG2KoWrVHbTx4p5WclLQe
   g==;
X-CSE-ConnectionGUID: ll4mL911TP6X7XaOgqSi5w==
X-CSE-MsgGUID: bdXxMha4TieS6ddgkQKwzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5278311"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5278311"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:34:02 -0800
X-CSE-ConnectionGUID: mestQWR5TfSaJoq6hhRG4Q==
X-CSE-MsgGUID: +g/MD6klRuKuoYzgSTPxRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15600865"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:33:57 -0800
Date: Thu, 3 Dec 2026 18:33:54 +0200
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
Message-ID: <axGZ8ql5zlmFyzKO@ashevche-desk.local>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
 <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
 <axFUz_LkQH-VHc8N@ashevche-desk.local>
 <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
 <axFf0BwAZAcU1mai@ashevche-desk.local>
 <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
 <axF5yvztR_VnOXmO@ashevche-desk.local>
 <CANiq72kGySL7Sc4cSecn=AWmLBK5KjrkfCX9T=z83LbFtkt9pA@mail.gmail.com>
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
In-Reply-To: <CANiq72kGySL7Sc4cSecn=AWmLBK5KjrkfCX9T=z83LbFtkt9pA@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 04:11:25PM +0100, Miguel Ojeda wrote:
> On Thu, Dec 3, 2026 at 3:16 PM Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> >
> > Please! We really need to clarify more to avoid such time-consuming
> > discussions.
> 
> Sounds good, will do.
> 
> > Yes, it's fine, but Closes + Reported-by are distinct even if in a wrong order.
> > (and even if there are 2+ of those pairs, but yes, order helps to connect).
> >
> > Link is broader tag. And when unreferred it's really hard to see. Even in the
> > above citation the Link is only allowed when the issue is fixed *partially*
> > which means to me that the commit message should probably mention that
> > explicitly and use _referred_ Link tag.
> 
> Hmm... I am not sure I follow or if we are disagreeing or not here.
> 
> If the issue is closed, then one uses Closes. If it is partially
> closed, then one uses Link. Either way, it follows the Reported-by and
> thus it is clear it is about the report. It is unrelated to other Link
> tags used by the commit message (which yes, would ideally be
> "referred" from the text, and ideally not placed right below that kind
> of tag).

Yes, that's how it is documented now. But this is exactly the problem
that if there are 2+ Link tags and they for some reason follow each other.
Consider this example

  Reported-by: First Last
  Link: blablabla
  Link: foofoofoo

Which one for which? follows doesn't mean immediately follows. I think
the partial fix has to be a referred Link.

> If it is not obvious why the commit only partially closes it, then
> sure, one can add a comment in the commit message. I am not
> disagreeing with that (on in general with adding clarifications where
> needed).

Again, it's not clear even with a single link. Because in my mind, like
we just noticed in the discussion, even message-id like Link tag at a
brief view is odd. I need more energy to understand why that Link tag is
in the message.

> Similarly, Suggested-by can be followed by a Link (the docs don't say
> that, but that is my suggestion, so that we can consider those also
> "referred").

I think it's not required, but if it has some useful information *in addition
to* the commit message of the patch, the referred Link can be added.
Consider this example:

 message 1:
 (From: First Last) I suggest you to use temporary variable.

 patch:
 Use temporary variable for blablabla.
 Suggested-by: First Last

In this case any Link tag is redundant in regard to the Suggested-by as it
*does not* add anything to the commit message.

> And then there are the msgid ones which are also "referred" since they
> have a different domain for that purpose.

These are the only Link tags that I consider referred by themselves.

> And then there are other Links, for which, yeah, I agree one should
> add a reference when useful (though not mandatory today, from my
> reading of the docs).

Yes, that's what I want to.

> At the end of the day, this is about trying to confer information
> without repeating ourselves too much...
> 
> > No, the point is to have the same (or close enough) idea to be implemented.
> > If the suggestion was a doctored record, how can we rely on it? It has to
> > be acknowledged. Or at least it should need an acknowledgement.
> 
> I don't follow what you are trying to say. The tag doesn't require
> permission, and thus nobody should hold you accountable for someone
> else's mistake.
> 
> Nobody "relies" on this tag for anything, or at least I am not
> understanding what you meant by "rely on it". What do you think people
> rely on it for?

Imagine if the "suggested" idea was bad at the end, but there were no such
(confirmed or acknowledged) suggestion, this will affect *my* reputation in
case somebody put *my* name to that tag. This is an important nuance I think.

> > Yes, if anybody uses *my* name for something, I really wanna check that.
> > There were several cases when I explicitly mentioned that Suggested-by
> > with my name was a mistake. And that's why it needs the acknowledgement.
> >
> > We need to clarify this in the documentation as well.
> 
> That would be a change to the current policy (from my reading of the
> docs, at least, i.e. not just a clarification), which may be fine (and
> I understand it can be frustrating if someone makes a mistake with
> your name), but there is a cost to require permission in all cases
> too, i.e. it is a balance.

Yes, and currently it assumes that Suggested-by person should confirm
the suggestion. Currently it works "by trust" which might be abused or
mistaken. In lieu of the tons of emails nowadays it's really hard to
follow all of them and filter Suggested-by (yes, there are tools that
may help with filtering, but still needs an additional work). My point
is that for the maintainer the unconfirmed Suggested-by should be not
recognized as a such.

> In any case, when someone adds such a tag, there is a chance to
> correct the mistake, since one should be Cc'd, plus the maintainer
> should also check the tags make sense when applying. But mistakes can
> still happen, of course.

Right.

> Recommending a Link to follow the Suggested-by may reduce the number
> of mistakes too, which is why I was bringing it up.

I'm not objecting that, but having it just to repeat what's already written in
the commit message is not valuable in my opinion.

P.S. I'm truly don't know where you get so much time and energy for this
discussion. Let go with documentation update rather than continue spending
precious time on this.

-- 
With Best Regards,
Andy Shevchenko


