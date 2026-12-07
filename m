Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655367;
	b=q0+QgkBvIuVVdtTsgbqfqEoU6XzIbc5rESaSACofO2BFyX4nRTVVCO+9FBsbTglo3m/u
	 8mzWeTOZORxth8bHEKG5vZdL+8j3ITCYpMsOAIUJsXZuOffllpu77PHuAWA0ADUXBekv3
	 VFa93krqH2UxfQUNDJ0Vevs/bwEw6zhc3XvcLZBcPumjM1dVYz/TG0ZP3bY0akwBkwUQ/
	 6rLCN5CHk9JbKuKcFjZ0+6k7NUxyjMBnbEnGOox9szZneM2KHhOjLddryTuEm0/poefFD
	 ylW5xYTe1TR8Iu2ZjLCsvcCpMxpq4nXjKpFCBWrMC/qjGISh3C++Taqh9ovBRvTvPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655367;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=heCqvm0UwSkXP0Hnx9kcxxlpiryrnE9lX7462q+dGow=;
	b=DFO0iNSp2UO6b8O6K0BfWWaktLRug6NKTi4+N5SrPZCDwvLKvnASM6+A5vNKX1fC9TcD
	 AqeFB9ogyu7F0EI9ksPPzbjAOr8h0MmVb52ehhZ8pS6rhGeudFAJ4G85GJs+QjzEkShoB
	 vWZnhDcdWj/+Lh1trEclZY8EzTcZTOSIYatIlKNbIrhaFXEopsH4xhIK8t4tEUMHnKohW
	 RN4R0OiuNWUI9E8hW16p4TL5XxSyd2aFU4dLANpLXdeIUNTOc7kebFOPLYtoNB9eRxoRa
	 jROJjxVfXg6S/pbeDoPdIfban5qDTSnlXUQcTup+6pytsIj0WShDJP8sK3Qg5kKpLaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPpUP0Ek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A48A606A698;
	Mon,  7 Dec 2026 14:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPpUP0Ek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EE4E1F00A15;
	Mon,  7 Dec 2026 14:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655367;
	bh=heCqvm0UwSkXP0Hnx9kcxxlpiryrnE9lX7462q+dGow=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iPpUP0EkBTku0QIv9IGFIVoysYVeWO6jW0e5OYD168K5UHzcKffp+2AeKv4eIGipv
	 2koYAs/AN7WqEsOocAaAKEeZIfsHuu/DUIrS3EutwCOJkL/fkm8nHzFVK7iY1UUe9x
	 XJG9PJjsdSXeYNdAWe8VLm8kjUF6/EeUj1itvec8mcY2ucMFpsHwLElKfrbpM41DU2
	 DzU3n5qInKiCJhViDxDBpVW2Bv6zZL8LWrmq2XKx27sFDNK2FWx2B8nOcuNxgIRnC0
	 /F1PCajXbxI9Nw7DcaIqba14QfubTO+pqT1RzfePYSVXNfV/ap9DwoDvYXmZQ3Yn1q
	 W5eV/rmf5NAdQ==
Date: Mon, 7 Dec 2026 22:56:03 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Daniel Balint <dbalint@google.com>, Lee Jones <lee@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com,
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev,
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Introduce cros_ec power monitoring
Message-ID: <axbJA6NJmPC7RLuT@tzungbi-laptop>
References: <20261130201635.3600292-1-dbalint@google.com>
 <20261205232130.64a8889e@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205232130.64a8889e@jic23-hlaptop>

On Sat, Dec 05, 2026 at 11:21:30PM +0000, Jonathan Cameron wrote:
> On Mon, 30 Nov 2026 20:16:33 +0000
> Daniel Balint <dbalint@google.com> wrote:
> 
> > This series adds the ChromeOS EC On-Device Power Monitoring
> > (cros_ec_pwrmon) driver to read onboard power-monitoring ADCs, such as
> > PAC194x, wired through the embedded controller (EC).
> 
> This looks good to me, but I'm going to let it sit a while longer
> in case any of the cros_ec related folk have time to take a look.
> 
> Added Tzung-Bi who has been reviewing some stuff for the
> iio/common/cros_ec_sensors/ folder recently and may want to take
> a look at this.

Thanks for looping me in.  Sorry for the delay as I hadn't had a chance
to look at this earlier.

I've reviewed and replied directly on [PATCH v3 1/2].
