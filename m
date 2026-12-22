Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964386;
	b=yI2Gi8K5aQLe6lFbxyKGUe/0FboxeinoHUTbz+uQoUYgMCRLLJSN3BQYNFTpZGOudXyo
	 FYmrDuBb496uLSdQCGi9pYGz60ODbmcB7W5BYUV/rVLUNHVWukTi34JdTt1spEQjm7RCv
	 8/B9Qsss+ip9DM/szUhK90jCmBf/BK/3MhFQQau/eSSn+eC5XuKEN/SXpZKpQUSZLihsb
	 fTzFsG7LZbcl6efJNrXVt8KQAjSwH2aea3B6HxyneHyWR1nqct/ktmVixrhK9PDnhIddR
	 YnsS1+O2KVrK6cFRdh2RIA1jUCCgEMl4YYO5H1cP+wl8/iIMvzLGH17Mq51RflfCp9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964386;
	h=DMARC-Filter:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:CC:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Originating-IP:
	 X-ClientProxiedBy:X-FEAS-BEC-Info:X-FEAS-Client-IP:
	 X-FE-Last-Public-Client-IP:X-FE-Policy-ID:X-FE-Hostname:
	 DKIM-Signature;
	bh=8ppATru/NkEIUhUNN4526dHiliZoxnfr/HF4K1ZH0Ss=;
	b=nCaA8xWchIN9gDMyR6HtdRWMeV22uqSdhfdABrxhdwB7/JCbUfY/J0g4JdVHv/GyY2zS
	 5mEzK2H76bo+Gdn6EhChONgXkSqxBol+D5rMllkDAy3r8qhlIc6yCMxlDiV5RNSZmgcGz
	 AbQvRCGMR6XHDFQrYIAuIrJ3mxgq32kLMel7SSXLcSfWEa93fUwb8gAk7U/5nR0NR1/pu
	 FvIIQewHNgMH2jO0ShgxVvdoqOdthcMYPGySQIO2LG4rEgEyE0GyjcISXF9LvLE7SjTu+
	 kE0L6gBT+JLds0jWtHiay6DDAEptJ8/tmsthNQmd63WUZ5B2sd8tZGvDKOeJfYkGZ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=lTCp2ZYx;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79C1606A31A;
	Tue, 22 Dec 2026 18:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=lTCp2ZYx
Received: from smtp-04.utu.fi (smtp-04.utu.fi [130.232.207.47])
	by fortymile.utu.fi  with ESMTPS id 6BMIWLtI000845-6BMIWLtK000845
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 22 Dec 2026 20:32:21 +0200
Received: from ex19-16.utu.fi ([130.232.247.56])
	by smtp-04.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <jaakko.ma.koivisto@utu.fi>)
	id 1xg4er-008ss6-Ks;
	Tue, 22 Dec 2026 20:32:21 +0200
Received: from localhost (91.145.105.139) by ex19-16.utu.fi (130.232.247.56)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 20:32:21 +0200
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 22 Dec 2026 20:32:21 +0200
Message-ID: <DNRH5ZMML85E.2HVP4MH8JTN3J@utu.fi>
CC: Jaakko Koivisto <jmatko@utu.fi>, Andreas Klinger <ak@it-klinger.de>, David
 Lechner <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
	<linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 3/6] iio: chemical: sgp40: Replace manual locking
 with guard()
From: Jaakko Koivisto <jmatko@utu.fi>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko
	<andriy.shevchenko@intel.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261210133756.1122466-1-jmatko@utu.fi>
 <20261210133756.1122466-4-jmatko@utu.fi>
 <axrHH1xpA3EBqo6V@ashevche-desk.local>
 <20261213195907.3149e674@jic23-hlaptop>
In-Reply-To: <20261213195907.3149e674@jic23-hlaptop>
X-ClientProxiedBy: ex19-05.utu.fi (130.232.247.45) To ex19-16.utu.fi
 (130.232.247.56)
X-FEAS-BEC-Info: WlpIGw0aAQkEARIJHAEHBlJSCRoLAAEeDUhZUEhYSFhIWkhZXkguLT4lWFxYWFhYWFBeUVxfSFhISFpdSAIJCQMDB0YFCUYDBwEeARscBygdHB1GDgFIWUhZXkgCAQta
 WygDDRoGDQRGBxoPSFhIWkhZXEhZW1hGWltaRlpYX0ZcX0hQSFhIWEheSFhIWEhYSFleSAkDKAEcRQMEAQYPDRpGDA1IWEhaX0gJBgwaARFGGwANHgsADQYDBygBBhwN
 BEYLBwVIWEhZXUgJBgwRKAMNGgYNBEYHGg9IWEhaWUgMBA0LAAYNGigKCREEAQoaDUYLBwVIWEhaXUgEAQYdEEUBAQcoHg8NGkYDDRoGDQRGBxoPSFhIWVBIBh0GB0Yb
 CSgJBgkEBw9GCwcFSFg=
X-FEAS-Client-IP: 130.232.207.47
X-FE-Last-Public-Client-IP: 130.232.207.47
X-FE-Policy-ID: 3:5:2:SYSTEM
X-FE-Hostname: fortymile.utu.fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; d=utu.fi; s=out-utu-v3; c=relaxed/relaxed;
 h=mime-version:content-type:date:message-id:cc:subject:from:to:references;
 bh=8ppATru/NkEIUhUNN4526dHiliZoxnfr/HF4K1ZH0Ss=;
 b=lTCp2ZYx7lGZkvwmyLO8c3y8WG1d1mgCDmEZzP7aaSnbdi+w/UM1eWYIlKWN0js9Gc2ePtsBRuis
	NrmgQGkZKWkqCB41d3w1jueNMMFYtmeWloy6PnIE3ymcuMsoz4OqEkmCj+iMOW8saKX9lWh5OLjW
	d+JvcTBcJ9Ej6LOsU2COGH2oIvoP7Y3WX5NZI0rafSDpYzQwLJAKYrRRJYpyu9yaj9ui69k/CHMr
	cHlMWRAjthHRz9e8vC7Bw2oMgebPfC41u81EXNnEuv0dXZVHQmrRnXOLJP1IKG0FglpucbgMgXRn
	63JwihlnrmBTfCaqhlCC77SUXF2yGHyqd6j87Q==

On Sun Dec 13, 2026 at 9:59 PM EET, Jonathan Cameron wrote:
> On Thu, 10 Dec 2026 17:37:03 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
>
>> On Thu, Dec 10, 2026 at 03:37:53PM +0200, Jaakko Koivisto wrote:
>> > Replace manual mutex_lock() and mutex_unlock() with RAII-style
>> > guard(mutex)().
>> >=20
>> > Extend the lock in sgp40_measure_resistance_raw() to cover the I2C sen=
d
>> > and receive cycle, preventing I/O-errors if the device is currently
>> > running a command, or clobbering the output of a previous command if
>> > a new command is issued during the sleep-period between i2c_master_sen=
d()
>> > and i2c_master_recv(). =20
>>=20
>> ...
>>=20
>> > +	scoped_guard(mutex, &data->lock) {
>> > +		x =3D ((int)resistance_raw - data->res_calibbias) * 106;
>> > +	} =20
>>=20
>> {} redundant.
>>=20
> It's a relatively simple bit of maths in a non hot path. I'd be tempted t=
o
> just take the lock for longer and use guard().
>

After some napkin math I have to agree. Even with the slowest CPUs
sgp40_calc_voc() will take about 20-30 =C2=B5s max. Since every VOC-calcula=
tion
will first call sgp40_measure_resistance_raw(), which keeps the lock for 30=
 ms,
the extra from sgp40_calc_voc() is tiny in comparison.

>> ...
>>=20
>> > +	guard(mutex)(&data->lock);
>> > +
>> >  	switch (mask) { =20
>>=20
>> Interestingly in one case you went into each of the switch-cases, here i=
s the
>> opposite approach. Any justification for inconsistency?
> I assume because in some calls the in read_raw the lock is taken in
> functions below that level, whereas write_raw it is in all of them.
>
> Whether that makes sense is a whole different question!
>

In sgp40_read_raw() two cases call sgp40_measure_resistance_raw() and
sgp40_calc_voc() which acquire the lock themselves. All other cases includi=
ng
every case in sgp40_write_raw() access sgp40_data members rht, temp, and
res_calibbias and take the lock to protect those. I think i'll just put the
per-case locks back to sgp40_write_raw() as it was in the original code.

> J
>>=20


