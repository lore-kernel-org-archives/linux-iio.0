Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279339;
	b=TWEIyxXh99UNcvuQyymn9uxUfl1G47qlaOAuCq+6s7mMO3VuzsKIexUWB6OgFRIN1IjU
	 h73eaa5ToU78Vd9b8oAJDTkxNwJAz76crODjlJ3E1ZHb2bs6mcJGvnYC0B78KDwtgb2/w
	 k0e0Gk4qyXt5inQObAzRX/K0G14n9ymUqLoqqqpN+rAAkzFpeh+60gwaFw0oVEc+QLfPR
	 3vYFDnp2hye4t0fqAfUZ4aJafrk04fr41wb9/+rdWRblfu0Q4ZxEiSXDJ1bAGoAhYrRkg
	 dDn7dMhhXNZ+hXONkGA9882evabhnBcWZVFJGRo5AZ2DdwSY5Xe4in699ewXXtxtN4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=pw/kpF0WR4L9WsQgxlLJO0LvFyNxa4fYvlCAk290GTo=;
	b=c7HvP6pp3JyBbWd9Yhrae1pK7Q/I1lPIE8d/ClVw1jB33sG5Eh8TOF8S1NxxrfZ7u/JC
	 cRrNySmLWvF3Yl37Qfcs0S3dsTZAi4fvB0OnL069bkBVpTBmbkDz7D/PzqRVgS00YS53x
	 6hwPlRj+gWUnqrfkEBPlj5j8qWvtpLIHduauFZWuvs8wlH0fq7hmBIiKV615HNYXOvfcs
	 6I/RUmhihTI/BqLaw5+M/LOTvYzSfduoPzHmT2+RTiOL/ueQq67RBePu8NsEna2TqIddq
	 4X2le9zautzR0q4MgihGHoa8SXID5hfLxyx8xnx6beTzV84EWbBfpxxwVx0yOWx/Z0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo6qi3Lo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178C6606A31D;
	Mon, 14 Dec 2026 20:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo6qi3Lo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8781F00936;
	Mon, 14 Dec 2026 20:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279338;
	bh=pw/kpF0WR4L9WsQgxlLJO0LvFyNxa4fYvlCAk290GTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bo6qi3LoXwAKXuyJP2TDz3AuVqLp9nk+SCQQG5WmQdJuO2DkEPZ6dkstCzw7nwl5r
	 Jri1939EEO4n1fAVjIoiLu7Cei20o25gdtNDrzxGL8mG3bNXzqiqfcc/jZ9zoiBzm9
	 40dlLThMWGkgOqpuvu+qYgOJtqAO7sg90Wwdb5Xc4rTvXwWDg5hRxhh6FbAElyQHiU
	 gn8Xa5lOtm3IIbBQElrb0Hdx8gm8tlQmOYjy23uAL+fibRnMeh6lRa7PApywaGh3Fc
	 pQpl+EU8urg7yns/DDE4hObhtEc1IKWWKi1JudxeS2VxXACq/8iIRh9wtQzxUvHaxu
	 pk52sdfmCIrkw==
From: William Breathitt Gray <wbg@kernel.org>
To: contectforbusiness@proton.me
Cc: William Breathitt Gray <wbg@kernel.org>,
	"ilpo.jarvinen@linux.intel.com" <ilpo.jarvinen@linux.intel.com>,
	"linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] counter: intel-qep: reject non-memory BAR 0 in probe
Date: Mon, 14 Dec 2026 15:15:29 -0500
Message-ID: <20261214201530.364551-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <8oFXYsSVzQsW55G_cQk82UdHJMMjSisJhYI5SsJkSk6K7I87rzc1K3zFvCpG9ntnP2sVWruczWzovF1WxnjLTwFSm0dac2lF20GWIEEclgM=@proton.me>
References: 
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1001; i=wbg@kernel.org; h=from:subject; bh=aaAMfKqReYO/gGq8OmJX3Oqz63O5cAmv7iYefRkCi4U=; b=kA0DAAoWtUhWyr4SIysByyZiAGsgTkah7QqQwLZjmFLvqiS4mOqR5dZT0IJFXfO3OzekSlu49 oh1BAAWCgAdFiEEjTfN3eDSJSj46J+2tUhWyr4SIysFAmsgTkYACgkQtUhWyr4SIytixAD8CFI8 it68FwTz8COYIzyz9acOX9nmaBg/xzODefHFhKkA/2BHAauMpLEAVNRkKCrpZKCh7ikbCwi41Q2 Vzc2ETFcH
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 01:27:58PM +0000, contectforbusiness@proton.me wrote:
> intel_qep_probe() maps BAR 0 with pcim_iomap_region(pci, 0, ...)and then unconditionally calls intel_qep_init(), whose first
> access is a readl() of QEPCON (offset 0x00) on the resulting
> cookie. If BAR 0 is an I/O-port BAR, pci_iomap() returns a port
> cookie rather than an MMIO mapping, and readl() dereferences
> that tiny cookie instead of issuing port I/O, faulting in
> probe.
> 
> Normal PCI ID matching never binds this driver to such a
> device, but driver_override can force it: probe ignores the
> device id, so the dummy override id does not stop it.

Driver overriding is disabled in the latest driver-core branch.[^1] The
intel-eqep driver does not explicitly allow untainted driver_override,
so this patch no longer appears necessary with the upcoming driver-core
changes.

William Breathitt Gray

[^1]: https://lore.kernel.org/all/cover.1796376468.git.u.kleine-koenig@baylibre.com/
