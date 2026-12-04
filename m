Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382854;
	b=FQBUP+ASzdE2VbAdJFCZXDeFjGWoP9QvE6mFTDf7MoKUq0BARcwXNbnmVmG+73bFKgkq
	 ASAWRRbGNpICACuPJ7jDzkfn8uGL6JSA3HHIt0DG3YawPI/5MJm29gBWkSTyg/KvzWKvr
	 Q9fazJnBjn6GSdujjWuBEDUrcQFX2GnlKQVWLn2Ii1K+i7Edd4u3lOg5EqT0/K0a/artr
	 M1CNaDEV1zCngR94wFftLDStomdm6i5Q7pZIBaSGStstyNigVrUdRmpmAmpc2YvrmiHpb
	 Iyt0jHxPSG437kmMe8MopDoD2n0vGsZgRuZrdRh1UJ56EZBJMhmH5RZ/1LyPeEOv7hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382854;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ScoPNsQ89j7ZwknaFt6e/Ez6tcMd0y0M9Iim1n5c2kU=;
	b=ollG0Fnrx8ZOZKTHnfSL1aObzuP4OwRUzdcpfg+blk1Cjl41glbjvheEi6v+Q8Lf6kuh
	 fnlik2iAznuGDqnff2P5m8bPPj1EE30ITDxt3R6ffG/YUdrSASGtOahW8duBGENbbkFw1
	 YWQCPW/afxhEACTydHP2pQmz+6qYLGsQaM0Au8w0lrGvPOylOYtokjSXrA7TNfaRRHUkp
	 j0dzFlKlsJQEI6wMsg+1MkxATFnqnwQoJeI101Fhb4ue8ryOXB5+7hSM0zHf9UF63cTSW
	 6xnL8Mjl5G7t5nUmPVexuDUvVqjL3HU/2HZqcA8Ait9MDznrlUcLAHnjRogWXkmp6aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vcsz/sDZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27F8606A338
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vcsz/sDZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382854;
	b=eHlZx7N9uzHTsVbi3dLTov3pGZDle4Et7rQuotZeCdteOSqns27hYhnOFyE96sHwgECh
	 m30a1s49T/+okQejUwuJugjkLdc2Q0wl4jov8DCk3CXN/zOZoDntC7rB+EdGPQ7rMlTWh
	 Gy54NSgEp9YIF3cCsLfJ7ORCnSBAlp7SxKRtgi6FUwRbvrMCt9o4wOaqVVD/uUBLUhrnM
	 aLkpuXh8HrZtLH3dVgjNoljq31f0/iWIxtRGl66w6EpZpUx8pGSHozujB9/PNXnPU6pGn
	 1ic7NfYwl8NS35WhI4KhjDF/jTsT1H+C86Jg5Y9dp6tFT9UEk7GsdCaCDO8W/KvBrNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382854;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ScoPNsQ89j7ZwknaFt6e/Ez6tcMd0y0M9Iim1n5c2kU=;
	b=XfYuh2XiPGmkISGsNjYU+SRJOriNkTki1e/xh4371iAeD4rYpysqSjprkA8sA14NBxe/
	 lVHOHCAQhBGA7t3m4LfDieq9SUWFDwIGyqIkPKIeDkzECrh2TsnHeOQXCQAVdBgiAWw8E
	 vV2w2pUU6BL4IDuEYxdPDosR50gSFdt1KOItJRpcoi24ZJ4ehpWtd5lF6a7NgTtLmL3CR
	 OsW4Gbn6kF9rtwe1n9g+2ZWaInZHCxVQia4UeUJbCOA9b09qnvilVhcj8G6uGSBtXQ5gy
	 jggKWc8pUjVXKCoU5jQw101TYgP4d6uXKRiwrXJcrsbJEE9iNN3YKXdftxcId+j0TdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 046541F00A07;
	Fri,  4 Dec 2026 11:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382854;
	bh=ScoPNsQ89j7ZwknaFt6e/Ez6tcMd0y0M9Iim1n5c2kU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Vcsz/sDZTs1zw+ZLqhHyJX/2wxWRBls0bXwesMrwJaYTe5YkapGfUDWNIwulnXUx0
	 NijreFvtukVH36ycqwHJi5Bw4CMchP2QBY69Tqx2LJXc8WK+RvlwqeIZpC7GOyi7wy
	 zMe6YdRcckENCEJsIpc6l1me/xGegyGRCsWrT1VxzK/8Fn9CsrgpAqwQcojiVNeM5O
	 bNOt/TaShQmxZNfJ2sSe43/y1cLqZ9ujIoN7yCdi+lentTi4USfTbHqsOBwaaXa4oB
	 0buea38SyAnOeYoO5RXUTXC5+iT0/oLZE+02PxGrm5HXTaLP6o2kpmaWGrFaHwSZ9/
	 LKCunTyOXt8qw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C7944DA83;
	Fri,  4 Dec 2026 11:13:49 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:13:04 +0800
Subject: [PATCH v3 13/18] iio: accel: dmard10: support mount matrix
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-work-v3-13-c7b74b9bc63f@hexin.host>
References: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
In-Reply-To: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
To: linux-iio@vger.kernel.org, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Puranjay Mohan <puranjay@kernel.org>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Ramona Gradinariu <ramona.gradinariu@analog.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux@analog.com, 
 He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2163;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=WrzAYHef2HvYnmm4hwnJF3DcL4hzvR1wpX3F7LTfv4U=;
 b=cwRwtrzZ1dnaZv+Sm+tpF7KQAGPTodfCApmeQdOlk4aE2c9YRvYBAE4OcPoc08U1tGvuPkHt2
 c943rNWMQRoBmATrftNdukRpUSZ8ux7gEIFjNaMZC25JMbAEwhsgOA4
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The driver ignores the mount matrix described by the firmware (ACPI
_DSD "mount-matrix" or the devicetree property), so the orientation
reported to userspace is wrong whenever the sensor is not mounted
axis-aligned with the display.

Read the mount matrix at probe time and expose it through
IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.

Signed-off-by: He Xin <hexin@hexin.host>
---
 drivers/iio/accel/dmard10.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/iio/accel/dmard10.c b/drivers/iio/accel/dmard10.c
index 8ba00fd579..d57fc129ba 100644
--- a/drivers/iio/accel/dmard10.c
+++ b/drivers/iio/accel/dmard10.c
@@ -51,8 +51,18 @@
 
 static const int dmard10_nscale = 76640625;
 
+static const struct iio_mount_matrix *
+dmard10_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan);
+
+static const struct iio_chan_spec_ext_info dmard10_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, dmard10_get_mount_matrix),
+	{ }
+};
+
 #define DMARD10_CHANNEL(reg, axis) {	\
 	.type = IIO_ACCEL,	\
+	.ext_info = dmard10_ext_info,\
 	.address = reg,	\
 	.modified = 1,	\
 	.channel2 = IIO_MOD_##axis,	\
@@ -68,8 +78,18 @@ static const struct iio_chan_spec dmard10_channels[] = {
 
 struct dmard10_data {
 	struct i2c_client *client;
+	struct iio_mount_matrix orientation;
 };
 
+static const struct iio_mount_matrix *
+dmard10_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct dmard10_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
 /* Init sequence taken from the android driver */
 static int dmard10_reset(struct i2c_client *client)
 {
@@ -195,6 +215,13 @@ static int dmard10_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(&client->dev, &data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(&client->dev, &data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	data->client = client;
 
 	indio_dev->info = &dmard10_info;

-- 
2.53.0


