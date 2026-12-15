Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318684;
	b=fh89/SxO/TgRLDC+oFjWH9m7ZuN3OPlH05dvNkF65FUKR2SUpNkIoPHzT4QhE42D8t9c
	 0A4vKPefNG32ztzVwfK7A7K+ghlRLnDW8WZ9R3gwIRboqNNGayeJzK6BW114sptqqTjcA
	 dV+qEjkU5VsHF3zMMSZXLKyZ+MFUnVNv+bdbZjlCH4+7kNCX6LIjun11yuexa5iXzuF9y
	 Mjl5PwiNu96pghXyrZJDGBOBWI07G52AFf5rCCzRjLZe+TqcXYdJi6JHg/x47RxCgpBB+
	 uwFyRcYY3tbig5hfYtrrKGKTjLrg5Y/O6/MJ35Z6r9ADQfyKAGA8oVKQ6DKYY/YBT5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318684;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:MIME-Version:Content-Type:Content-Disposition;
	bh=YPYKpNzezIuewOko4dJGOqPw2FZFx6XTQwzoZTx7Er4=;
	b=Fcn+nF13aaTAMd42sva7Za36+/fnGXHWJXcV5UJBe6dh2Zdwa+IqAjKA1oKircbPKLUc
	 NsnrdklHfgKEYU5qd5GIVzv0xN2PNgLbsmeVutZofrHTE09k1eHs0nC0FntLPGw+6oCLk
	 S38z0QbkdQr00aWYhBF4A+t0vw+ovsvgacHiRnEiJJ5AedGxcc25Nwflo+v9AP9WJfjXX
	 VgXa0KLYAdgJI8EZMn7WRO7y7TENFFCizcltWM+n9Xf01GVFBjGrrXWZNbQvkbKEuWRwQ
	 luxzAWZQRyyQGG76mzupSd83beIwtTgz+JX/qxnitEBmVmJuNIj+uhTVQ/vJIjN9TGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSXGbQU6;
	arc=none smtp.remote-ip=91.218.175.246
Received: from mta0.migadu.com (out-246.mta0.migadu.com [91.218.175.246])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FCB606A321
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13FCB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSXGbQU6
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZtfBSjOvVi2ki0fUDvRsw9jkrhVimly0/cqek/FwhSg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797318681; v=1; x=1797923481;
 b=BSXGbQU6j2vSLY6x6qa6K4psdq0Rq6rfqDXh0qd9B5sCm7cACWmBzVWs10VjUBznPzporZvL
 dOivqZF+LPpSEQKlDJ8Q3vX0rxd6kdPs9YagTfqobJ9be5IH83Ahay5oWrIUmVq16y0dOZJ6ACD
 tUjQOX3dP1QjPaFVeW3b7Syo=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 09f5559106c4e289;
	Tue, 15 Dec 2026 07:11:20 +0000
X-Mizu-Trace-ID: 09f5559106c4e289
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:11:08 +0200
From: Matti Vaittinen <matti.vaittinen@linux.dev>
To: Matti Vaittinen <mazziesaccount@gmail.com>,
	Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] documentation: iio: Add temperature scale
Message-ID: <ec8e39723be806468f66b0b9c5ce2adb97d90715.1797318584.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="tdQKM61/MMTbZ4UL"
Content-Disposition: inline

--tdQKM61/MMTbZ4UL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

While drafting some IIO guide, I noticed the scaling file for raw
temperature values is not listed. This was a bit confusing and for a
second I was thinking that I may have misunderstood something. It is
reasonable to assume, that while I am unique, there may be others who
are somewhat similar, and can thus end up having that second of
confusion as well.

Prevent accumulating more confusing seconds and add the missing
temperature scale file to the list of documented files.

Ps.
I still have a nagging feeling that maybe there is a reason for omitting
this file, and maybe I missed something. So second of confusion has
already become a good minute of feeling unsure!

Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>

---
I didn't add a Fixes tag as I am not sure if this is really a bug.
Furthermore, I did no checking to see which kernel version has brought
the temperature scale file - I just added it to the list where all the
other scales seem to be. The explanation for this list of files says
kernel version 2.6.35.
---
 Documentation/ABI/testing/sysfs-bus-iio | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/te=
sting/sysfs-bus-iio
index 2b6f57041763..35ae56b5741a 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -514,6 +514,7 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_rot_from_nor=
th_magnetic_tilt_comp_sca
 What:		/sys/bus/iio/devices/iio:deviceX/in_rot_from_north_true_tilt_comp_s=
cale
 What:		/sys/bus/iio/devices/iio:deviceX/in_pressureY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_pressure_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_temp_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_humidityrelative_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_velocity_sqrt(x^2+y^2+z^2)_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_illuminance_scale

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
--=20
2.56.1


--tdQKM61/MMTbZ4UL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsg6AgACgkQeFA3/03a
ocU1LggAyU95RcTFmqsjTCYjY2tL+HGLszbYxw/mzTDTtc6HFlauZ91XPdElOo2e
WPBjifzuvdaRsCMbO8/qQN2TCh0GqgCzR/CijgUQe2W4HrAWUX3HNC8fduIFp+5v
FfTOxv9LrpvCMwXOtAir+A18EM2C669YB0FpfbXqbv2BY/p8Z0Z+BONYh8oBi+7n
JdS8mgxK6qRnm+411F+QAMvsol/ZxJX9Vgse36UPTREfuySDzLC4iptdlN2P/twS
/W75zAhYhyMJkNekTRMgyMZ4wDXUO1R60cvoIQw/XluxoOHaJeZIxxxzS8S8+XYQ
3Sw0+qXPWa//jhYnce4+799BRjSBOg==
=iJST
-----END PGP SIGNATURE-----

--tdQKM61/MMTbZ4UL--
