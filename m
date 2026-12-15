Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372891;
	b=dh5+c9Wm1+fE3C/eOpB7feXO2062oMrVwar61XrNxvr5uh0u2z5ghsuD+rbDzG96Rf9Y
	 Q9CoNl/vwQLm9YJD+x0uyfC7R/rKceI5M6TAZBcLr2cIHPCoy1qgCJZ4385A8tBCej8G5
	 MiGfuYjBTfYomSNFBxe4VLZcSzBzinnz7Feb6C3cW1BzIHCKGIsgck31/eiI7UpKuswJL
	 MP65N550EFiRYEb3sbuArOrvGRIhc2IxZtCwiJeaAiJC+EkZLr2PyaoJXz3J8RcRzz14P
	 OFS1RhjDffxEA/8zq9oQeRn/inuv8dRstBYo3Bex+5x2LVYUsKTWQtUAKoQswWBiSKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372891;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Sw5B79T9wywLgpzqDDbCXfeV8Zw3kL0GxQoSZefnWo8=;
	b=GX64Lcy+yf0V7px1g8aA2W+jyNvCaYMnUcHPoiCfemZlwVPKCNQHkCvzNBbDegxpxOJI
	 LTLOwvdpwsFl+3at3Ugdsq/dQ9uPvhuLeJM3GaOettYjOZ8otlweQXYzr0T7AGZWUC0Qv
	 I9jHwGd8MMU0plqVLZtQNw0UJiKz08NqlEtdHiy632aLl8s7nvKlxd0s1GbWD/NjjKNoK
	 sf7XxBt+CVKiQfhOv1hlGEGVwAp35PkKLmpQZ9pAuz9jN+x/cvkw96B6Drt0sCI9sIG2z
	 e+mkd9Vd5KA2MYHahpIlaL/qh2f4aRjaE0kHGj4+WwGzKj5A5qEkKPiH6HnEi1+hY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PGcAqxnf;
	arc=none smtp.remote-ip=91.218.175.21
Received: from mta0.migadu.com (out-21.mta0.migadu.com [91.218.175.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1F4606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 22:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PGcAqxnf
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CKPyRjiuB78qIx4jbrlV51WxkxWUI9YNZ/7jQwDWQtw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797372887; v=1; x=1797977687;
 b=PGcAqxnfEs3VZYWIb2aGPPFtxxHZcNBzSfVXvS+IySkmtVpR49u1gy2IpRJy5NVJ+ZIE+lHL
 52uaXtP7u6n6JD/xaD2xFNAc3hqBtc7pYG7hMz6vF3fK5wZUkhNB2bGECgr4NNZuKBC+mfJ9ytL
 ZJWkR2HOnN0d4sTQlzSWSDsU=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0fcae030325f5d4b;
	Tue, 15 Dec 2026 22:14:47 +0000
X-Mizu-Trace-ID: 0fcae030325f5d4b
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
Date: Wed, 16 Dec 2026 04:14:07 +0600
Subject: [PATCH RFC 1/4] iio: core: add mount matrix helpers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-rfc-iio-core-mount-matrix-v1-1-6401b319bd8e@linux.dev>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
In-Reply-To: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797372881; l=4768;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=CKPyRjiuB78qIx4jbrlV51WxkxWUI9YNZ/7jQwDWQtw=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHvqiEwjouTHnKkcSS8liidh1ksNXRXW75+cN97uulU5N6ZGwnc4WrxWl1HxPym2tNer1yTtAMO
 CeMkHC1UUxAM=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

- Add helpers to core for mount matrix registration
  so that drivers don't have to reinvent the same process everytime.
- Add struct iio_mount_matrix* to iio_dev_opaque and allocate it for
  the drivers internally, only when needed.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
 drivers/iio/industrialio-core.c | 49 +++++++++++++++++++++++++++++++++++++++++
 include/linux/iio/iio-opaque.h  |  2 ++
 include/linux/iio/iio.h         |  4 ++++
 3 files changed, 55 insertions(+)

diff --git a/drivers/iio/industrialio-core.c b/drivers/iio/industrialio-core.c
index e96cb271755f..7c831103c8ae 100644
--- a/drivers/iio/industrialio-core.c
+++ b/drivers/iio/industrialio-core.c
@@ -564,6 +564,13 @@ ssize_t iio_show_mount_matrix(struct iio_dev *indio_dev, uintptr_t priv,
 }
 EXPORT_SYMBOL_GPL(iio_show_mount_matrix);
 
+const struct iio_mount_matrix *
+iio_get_mount_matrix(const struct iio_dev *indio_dev, const struct iio_chan_spec *chan)
+{
+	return to_iio_dev_opaque(indio_dev)->mount_matrix;
+}
+EXPORT_SYMBOL_GPL(iio_get_mount_matrix);
+
 /**
  * iio_read_mount_matrix() - retrieve iio device mounting matrix from
  *                           device "mount-matrix" property
@@ -597,6 +604,46 @@ int iio_read_mount_matrix(struct device *dev, struct iio_mount_matrix *matrix)
 }
 EXPORT_SYMBOL(iio_read_mount_matrix);
 
+/**
+ * iio_register_mount_matrix_from_fw() - register firmware provided mount matrix
+ *
+ * @dev:		device the mounting matrix is read from
+ * @indio_dev:		IIO device to associate the mount matrix with
+ * @acpi_method:	ACPI method name
+ *
+ * Fall back to iio_read_mount_matrix() if @acpi_method is NULL
+ * or it fails to provide the matrix.
+ *
+ * Returns: 0 if success, or a negative error code on failure.
+ */
+int iio_register_mount_matrix_from_fw(struct device *dev, struct iio_dev *indio_dev,
+				      char *acpi_method)
+{
+	struct iio_dev_opaque *dev_opaque = to_iio_dev_opaque(indio_dev);
+	struct iio_mount_matrix *matrix;
+	int ret;
+
+	if (dev_opaque->mount_matrix)
+		return -EEXIST;
+
+	matrix = kzalloc_obj(*matrix);
+	if (!matrix)
+		return -ENOMEM;
+
+	if (!acpi_method || !iio_read_acpi_mount_matrix(dev, matrix, acpi_method)) {
+		ret = iio_read_mount_matrix(dev, matrix);
+		if (ret) {
+			kfree(matrix);
+			return ret;
+		}
+	}
+
+	dev_opaque->mount_matrix = matrix;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(iio_register_mount_matrix_from_fw);
+
 /*
  * Regular abs(LLONG_MIN) causes signed overflow, which is undefined
  * behavior. This variant avoids that by performing the computation in an
@@ -1657,6 +1704,8 @@ static void iio_dev_release(struct device *device)
 	lockdep_unregister_key(&iio_dev_opaque->info_exist_key);
 	lockdep_unregister_key(&iio_dev_opaque->mlock_key);
 
+	kfree(iio_dev_opaque->mount_matrix);
+
 	ida_free(&iio_ida, iio_dev_opaque->id);
 	kfree(iio_dev_opaque);
 }
diff --git a/include/linux/iio/iio-opaque.h b/include/linux/iio/iio-opaque.h
index 98330385e08d..5a8291e4d3c1 100644
--- a/include/linux/iio/iio-opaque.h
+++ b/include/linux/iio/iio-opaque.h
@@ -31,6 +31,7 @@
  * @legacy_buffer_group:	attribute group for legacy buffer attributes group
  * @bounce_buffer:		for devices that call iio_push_to_buffers_with_ts_unaligned()
  * @bounce_buffer_size:		size of currently allocate bounce buffer
+ * @mount_matrix:		mounting matrix of a device.
  * @scan_index_timestamp:	cache of the index to the timestamp
  * @clock_id:			timestamping clock posix identifier
  * @chrdev:			associated character device
@@ -64,6 +65,7 @@ struct iio_dev_opaque {
 	struct attribute_group		legacy_buffer_group;
 	void				*bounce_buffer;
 	size_t				bounce_buffer_size;
+	struct iio_mount_matrix		*mount_matrix;
 
 	unsigned int			scan_index_timestamp;
 	clockid_t			clock_id;
diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
index 8b3fd7673293..9bdc37d383e0 100644
--- a/include/linux/iio/iio.h
+++ b/include/linux/iio/iio.h
@@ -135,6 +135,10 @@ struct iio_mount_matrix {
 ssize_t iio_show_mount_matrix(struct iio_dev *indio_dev, uintptr_t priv,
 			      const struct iio_chan_spec *chan, char *buf);
 int iio_read_mount_matrix(struct device *dev, struct iio_mount_matrix *matrix);
+const struct iio_mount_matrix *
+iio_get_mount_matrix(const struct iio_dev *indio_dev, const struct iio_chan_spec *chan);
+int iio_register_mount_matrix_from_fw(struct device *dev, struct iio_dev *indio_dev,
+				      char *acpi_method);
 
 typedef const struct iio_mount_matrix *
 	(iio_get_mount_matrix_t)(const struct iio_dev *indio_dev,

-- 
2.56.1

