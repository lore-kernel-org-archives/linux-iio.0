Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318937;
	b=Xf9cgRK4jOimq8NA2O9u4feskwm1P7pYJEV/HqaIHx/MXQaDdbY0DgT6hLbRdxil0dze
	 HP3k43A3n/i/BCNFseOC+KqY9ncUCUFRRLIaw+doxRANqIB9jQTA9GJuiswOQjmjSzRry
	 jLGk7LFLjwApHP9GzNA824XW6MefsBLxslbSfAGWA3LrQ3+PjGKEljpBSHtQS+2LkCjxl
	 rlitjAa3cuzoG3U3yWvMmwubT+oQYsDuinqRxhUVZ5aR6V0ICs4Y6E07fOTObzeklb7cR
	 FgSNqqMxS0yKTIDokUgJcDpT6BQq1Za7lJAXibmfO9D6BEXg9YCiEsZsDv/64JzMf6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318937;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:MIME-Version:Content-Type:Content-Disposition;
	bh=Rwu3tVVuwKb9ISEGCAOjdC9cYPLVxXyLI1IN3xeTiVA=;
	b=ZTdqMw15Lh7LC3/mkB/ii1ZVoa4JUsr3p2MXDv9HAguNSSJnToHjVRNBX+BZKzHeAVUA
	 xh0GBsB9JYkNrFhTMaH9fVs8cqc1/bqYNaHRgRJbgY7wGyhg50pEJW4QB+OoDfbYIpfsP
	 fEemhqmfS04FjEiFb5bayK1z463OFKP9IWQWkDtaF8RX83CMdqcuhTDaTiJjAJZId6vu1
	 POqY9xIgJveWwmjS22m2qo1QhE9ztrKZoPqyLScVaq3kL6p3Rgh+XGMy6S/BdUogj1Y1s
	 UTf9+sLSV1Che6wu01GFuctGL+E0bv+pqi8sy2RTgwi8QGbOo+tnaAOzqMcj6A011rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k0VJ3Ckr;
	arc=none smtp.remote-ip=91.218.175.51
Received: from mta0.migadu.com (out-51.mta0.migadu.com [91.218.175.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44276606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44276606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k0VJ3Ckr
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6ASOxCHpr2WgGVmVuGXOLjNLiPd0BNmI3uct6ztp1io=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797318935; v=1; x=1797923735;
 b=k0VJ3CkrXeIF7NLyUGux+x72HSGn4azL1gZiYV3izCcXVdCQMJAih95Upru0itr54ioJvNTt
 W0KdNI22mT2zLi3L2UImBU8ic6XewCdfJgeMJzQzHYkl1SP/dvAGEGEIN5Cr+1j60NUKS2uA6Og
 443H648gNqkPLV61sTH1DsHo=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id afd84e4beffced5a;
	Tue, 15 Dec 2026 07:15:31 +0000
X-Mizu-Trace-ID: afd84e4beffced5a
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:15:29 +0200
From: Matti Vaittinen <matti.vaittinen@linux.dev>
To: Matti Vaittinen <mazziesaccount@gmail.com>,
	Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: pressure: rohm-bm1390: Fix temperature reads
Message-ID: <95d8349bc0f3bfc5c07eaeeb20b16e4b759e9e02.1797318760.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="aRfmMMuC9h95sC5b"
Content-Disposition: inline

--aRfmMMuC9h95sC5b
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

The BM1390 data-sheet says that the temperature value is a signed two's
complement in the two consecutive 8-bit registers. This is also what the
scan-info in driver shows.

The single-shot raw-read treats the register value as __be16, which is
unsigned. This is then byte-swapped to host endianess (if needed), and
stored to an int. Storing the unsigned __be16 to a signed int does not
do sign extension because __be16 is unsigned, resulting negative
temperature values to be returned as large positive values.

This problem is present only for raw_reads of negative temperatures.
Buffered reads store data to 16-bit buffer, and correctly mark it
signed for the user-space to handle. Also, all positive temperatures
=66rom single-shot reads are correctly returned.

Fix the raw-reads of negative temperatures by casting the 16-bit
unsigned data to signed before it gets assigned to int.

Fixes: 81ca5979b6ed ("iio: pressure: Support ROHM BU1390")
Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>

---
Problem has not been verified by testing in real hardware. It was
found while writing some IIO documentation, and only some quick'n dirty
remove-all-hardware-access-and-hack-the-value type testing was done.
---
 drivers/iio/pressure/rohm-bm1390.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/pressure/rohm-bm1390.c b/drivers/iio/pressure/rohm=
-bm1390.c
index 7a6a16cffb66..2120a8e6aee3 100644
--- a/drivers/iio/pressure/rohm-bm1390.c
+++ b/drivers/iio/pressure/rohm-bm1390.c
@@ -217,7 +217,7 @@ static int bm1390_read_temp(struct bm1390_data *data, i=
nt *temp)
 	if (ret)
 		return ret;
=20
-	*temp =3D be16_to_cpu(temp_raw);
+	*temp =3D (s16)be16_to_cpu(temp_raw);
=20
 	return 0;
 }

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
--=20
2.56.1


--aRfmMMuC9h95sC5b
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsg6REACgkQeFA3/03a
ocVIbwgAyo1peOBWv8gWyd3PCVUS0YgQNdrO6qhnt+/MkNOu+9lzn41/qEtKS9U/
V69KMebHAgdgpv2ZYA9U7KN7rKof7EyozeKXis5YKVDlTNgmMVIyAAi6tmiTp64r
4rWvzgiX4lgdDtq4650+9tQT16j++EFyLxgfA03jE1HdIQO3wqE/C1fHAKEIHSZm
JcQxyl8XwRpm2M1rOnqnnSi3XM3mJ9WTNot9KMN7fMK55Tv3dweDPsU3cMI4/60O
WlBkm9Qo7TCfsxyVVMASo5qS7vqfcv9+lp0RcUeZ5KzaHv2awiAHHXCozyETkTV7
0MzN8xESxAobgNUbzEG4NnLFZ39UpQ==
=WjXU
-----END PGP SIGNATURE-----

--aRfmMMuC9h95sC5b--
