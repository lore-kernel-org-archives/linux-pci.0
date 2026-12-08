Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763619;
	b=gGUc9a58hMYPAG6JOOmJAxT0S67QG3oLr4cKVbQxjml5LJLuc0KsYAPxnnG4i3CsjtJv
	 jM6vza6Z5KR+9riEk/P3V7sOHY9izGvkTtaiwyKgYF5fWj+I2UJFi2Pp5mUcFIMv2160a
	 fuT5NU7G+AoNxeloBEBrAUtNRco5OvqOmL07CoryhaNS2DD0/ZjhICbGbFZgvJ6AYFYfg
	 Eo2WwPaBBYeY0SCbUonwk93vER/eN3+3Skpu7iAydXU6I091+uArvLXeO4Hzs8xXPmXoq
	 ZKQ+frCTnSRCt3eUjCWs0jnP29CMW3y9qPiLJCG6UGSDfr9/o7WjdRhD/0M/Fkca7/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763619;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NfUOG6SAT7juUOHRKnpWQSP7mpzJ2UimuoDjtPmKPww=;
	b=ISEZHzfDxN6iTPEhVeRW4lUjARpSKZi/cMaCK41cwOJ+GXT+gcgq5Cr2H27NDZYGZZpF
	 NLQkA7mlSlnEAT2bnHAd4xJX95sv15nvnlcf78v/LlrY8LWNEf7IJZ405OxZPpqu9qJLc
	 joQhdzWiz4i3jVZETuPHMsBOzORDOtvMI4d01sUY/0Ke+CrlkZWJG7uLzXip2GIeNInTL
	 he+SyIOQ9rl5vZHDbimi6+KAC2T8ODDnhMVe5s/pJUk7EpqZwpV7yMSmjOHdTb+qvJlWi
	 bCxBtPS/Rg2nDtQcaCkUZeL9JgCmTjzvyXWQnmeJDh1qSyYtZ6WqjzBXqk792JOAwSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Kppc26g/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFA8606A330;
	Tue,  8 Dec 2026 21:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kppc26g/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 556691F0092B;
	Tue,  8 Dec 2026 21:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763619;
	bh=NfUOG6SAT7juUOHRKnpWQSP7mpzJ2UimuoDjtPmKPww=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Kppc26g/YJeCsNFIdt5QXn45jiYwkoGt9FHvk7BHdkAdlsdcxMyGOkY+slcxUxqKs
	 rXYvNsaBTvdYzIoNz/NB3eTKf+3o1NZ5rtyKkje04U2/266Tt5DUd2J4XiWyA+TvQe
	 /vdMgXabG6pabwlxw828QzhxDYqEvG2oVv2EENAiyxheY9h6u6mKhELIk2Bln00WLw
	 ETK+bcW0wJeUXR1Dsvowt3hGlXb0n+Lprm3F6LijEd5T/pfUkDi8B1RlPzwy5Q8CZ6
	 XLoNU6cQ4FZ82obm2oOSWDOuaj6WHDiN/UYCEoo3Bfy4yuhNHoHTSqYkEgPqkd9crG
	 9KZD88/Hk/vTg==
Date: Tue, 8 Dec 2026 21:00:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: Alison Schofield <alison.schofield@intel.com>, Bjorn Helgaas
 <bhelgaas@google.com>, Dave Jiang <dave.jiang@intel.com>, Davidlohr Bueso
 <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>, Vishal Verma
 <vishal.l.verma@intel.com>, linux-cxl@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Li Ming
 <ming.li@zohomail.com>, Joshua Machauer <machaujo@amazon.de>, Alex
 Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com,
 alwilliamson@nvidia.com, Sai Yashwanth Reddy Kancherla
 <skancherla@nvidia.com>, Vishal Aslot <vaslot@nvidia.com>, Manish Honap
 <mhonap@nvidia.com>, Jiandi An <jan@nvidia.com>, Richard Cheng
 <icheng@nvidia.com>, linux-tegra@vger.kernel.org, Alejandro Lucero Palau
 <alejandro.lucero-palau@amd.com>
Subject: Re: [PATCH v18 04/19] cxl: Embed decoder configuration in a
 standalone structure
Message-ID: <20261208210016.36bbd91b@jic23-hlaptop>
In-Reply-To: <20261205041453.3946529-5-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
	<20261205041453.3946529-5-smadhavan@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat,  5 Dec 2026 04:14:38 +0000
Srirangan Madhavan <smadhavan@nvidia.com> wrote:

> Define cxl_decoder_config independently and embed it in cxl_decoder. Update
> decoder field accesses without changing behavior, so reset snapshots can
> reuse the configuration type without struct_group_tagged().
> 
> Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
> Reviewed-by: Richard Cheng <icheng@nvidia.com>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
> Reviewed-by: Li Ming <ming.li@zohomail.com>

This got me looking at cxl_hdm_decoder_init().

For cases other than CFMWS decoders and pass through ones we
are using an ida to get an id we already know  (as it is the
number of the decoder) and then assuming we can use that as the
index of the decoder.  This seems very odd to me.

Maybe we can separate the different cases and avoid the ida
where not needed?  

Passthrough is always 0 anyway so easy.  Only the fixed memory
window ones need the ida.  So move it up a layer, then pass it
in to cxl_decoder_init()

The reason I was wondering is that if we do there are bunch of
places in this refactor that can bcome

	->config = (struct cxl_decoder_config) {
		.id = id,
		...

Which would be a readability improvement I think.

Note the gain only really occurs after the config structure is
added and hence the init of the data is separate from the struct
device.

Would need a precursor patch looking something like (LLM generated,
I haven't done more than check it did what I asked it to!)


diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index 6329eb3b9214..f1b4ed62efce 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -62,7 +62,7 @@ static int devm_cxl_add_passthrough_decoder(struct cxl_port *port)
        cxlhdm->interleave_mask = ~0U;
        cxlhdm->iw_cap_mask = ~0UL;
 
-       cxlsd = cxl_switch_decoder_alloc(port, 1);
+       cxlsd = cxl_switch_decoder_alloc(port, 0, 1);
        if (IS_ERR(cxlsd))
                return PTR_ERR(cxlsd);
 
@@ -1254,7 +1254,7 @@ static int devm_cxl_enumerate_decoders(struct cxl_hdm *cxlhdm,
                if (is_cxl_endpoint(port)) {
                        struct cxl_endpoint_decoder *cxled;
 
-                       cxled = cxl_endpoint_decoder_alloc(port);
+                       cxled = cxl_endpoint_decoder_alloc(port, i);
                        if (IS_ERR(cxled)) {
                                dev_warn(&port->dev,
                                         "Failed to allocate decoder%d.%d\n",
@@ -1265,7 +1265,7 @@ static int devm_cxl_enumerate_decoders(struct cxl_hdm *cxlhdm,
                } else {
                        struct cxl_switch_decoder *cxlsd;
 
-                       cxlsd = cxl_switch_decoder_alloc(port, target_count);
+                       cxlsd = cxl_switch_decoder_alloc(port, i, target_count);
                        if (IS_ERR(cxlsd)) {
                                dev_warn(&port->dev,
                                         "Failed to allocate decoder%d.%d\n",
diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
index f3705ea44db7..e8db74787dfb 100644
--- a/drivers/cxl/core/port.c
+++ b/drivers/cxl/core/port.c
@@ -433,7 +433,6 @@ static void __cxl_decoder_release(struct cxl_decoder *cxld)
 {
        struct cxl_port *port = to_cxl_port(cxld->dev.parent);
 
-       ida_free(&port->decoder_ida, cxld->id);
        put_device(&port->dev);
 }
 
@@ -465,7 +464,9 @@ EXPORT_SYMBOL_NS_GPL(to_cxl_root_decoder, "CXL");
 static void cxl_root_decoder_release(struct device *dev)
 {
        struct cxl_root_decoder *cxlrd = to_cxl_root_decoder(dev);
+       struct cxl_port *port = to_cxl_port(dev->parent);
 
+       ida_free(&port->decoder_ida, cxlrd->cxlsd.cxld.id);
        if (atomic_read(&cxlrd->region_id) >= 0)
                memregion_free(atomic_read(&cxlrd->region_id));
        mutex_destroy(&cxlrd->regions_lock);
@@ -2028,24 +2029,21 @@ static struct lock_class_key cxl_decoder_key;
  * cxl_decoder_init - Common decoder setup / initialization
  * @port: owning port of this decoder
  * @cxld: common decoder properties to initialize
+ * @id: decoder instance id, unique within @port
  *
  * A port may contain one or more decoders. Each of those decoders
  * enable some address space for CXL.mem utilization. A decoder is
  * expected to be configured by the caller before registering via
  * cxl_decoder_add()
  */
-static int cxl_decoder_init(struct cxl_port *port, struct cxl_decoder *cxld)
+static void cxl_decoder_init(struct cxl_port *port, struct cxl_decoder *cxld,
+                            int id)
 {
        struct device *dev;
-       int rc;
 
-       rc = ida_alloc(&port->decoder_ida, GFP_KERNEL);
-       if (rc < 0)
-               return rc;
-
-       /* need parent to stick around to release the id */
+       /* need parent to stick around until the decoder is released */
        get_device(&port->dev);
-       cxld->id = rc;
+       cxld->id = id;
 
        dev = &cxld->dev;
        device_initialize(dev);
@@ -2062,19 +2060,19 @@ static int cxl_decoder_init(struct cxl_port *port, struct cxl_decoder *cxld)
                .start = 0,
                .end = -1,
        };
-
-       return 0;
 }
 static int cxl_switch_decoder_init(struct cxl_port *port,
-                                  struct cxl_switch_decoder *cxlsd,
+                                  struct cxl_switch_decoder *cxlsd, int id,
                                   int nr_targets)
 {
        if (nr_targets < 1 || nr_targets > CXL_DECODER_MAX_INTERLEAVE)
                return -EINVAL;
 
        cxlsd->nr_targets = nr_targets;
-       return cxl_decoder_init(port, &cxlsd->cxld);
+       cxl_decoder_init(port, &cxlsd->cxld, id);
+
+       return 0;
 }
 
 /**
@@ -2093,7 +2091,7 @@ struct cxl_root_decoder *cxl_root_decoder_alloc(struct cxl_port *port,
        struct cxl_root_decoder *cxlrd;
        struct cxl_switch_decoder *cxlsd;
        struct cxl_decoder *cxld;
-       int rc;
+       int id, rc;
 
        if (!is_cxl_root(port))
                return ERR_PTR(-EINVAL);
@@ -2102,9 +2100,20 @@ struct cxl_root_decoder *cxl_root_decoder_alloc(struct cxl_port *port,
        if (!cxlrd)
                return ERR_PTR(-ENOMEM);
 
+       /*
+        * Root decoders describe platform address windows (e.g. CFMWS) that
+        * have no hardware instance number, so allocate one.
+        */
+       id = ida_alloc(&port->decoder_ida, GFP_KERNEL);
+       if (id < 0) {
+               kfree(cxlrd);
+               return ERR_PTR(id);
+       }
+
        cxlsd = &cxlrd->cxlsd;
-       rc = cxl_switch_decoder_init(port, cxlsd, nr_targets);
+       rc = cxl_switch_decoder_init(port, cxlsd, id, nr_targets);
        if (rc) {
+               ida_free(&port->decoder_ida, id);
                kfree(cxlrd);
                return ERR_PTR(rc);
        }
@@ -2134,6 +2143,7 @@ EXPORT_SYMBOL_NS_GPL(cxl_root_decoder_alloc, "CXL");
 /**
  * cxl_switch_decoder_alloc - Allocate a switch level decoder
  * @port: owning CXL switch port of this decoder
+ * @id: HDM decoder instance number within @port
  * @nr_targets: max number of dynamically addressable downstream targets
  *
  * Return: A new cxl decoder to be registered by cxl_decoder_add(). A
@@ -2143,6 +2153,7 @@ EXPORT_SYMBOL_NS_GPL(cxl_root_decoder_alloc, "CXL");
  * Host Bridges / Root Ports.
  */
 struct cxl_switch_decoder *cxl_switch_decoder_alloc(struct cxl_port *port,
+                                                   int id,
                                                    unsigned int nr_targets)
 {
        struct cxl_switch_decoder *cxlsd;
@@ -2156,7 +2167,7 @@ struct cxl_switch_decoder *cxl_switch_decoder_alloc(struct cxl_port *port,
        if (!cxlsd)
                return ERR_PTR(-ENOMEM);
 
-       rc = cxl_switch_decoder_init(port, cxlsd, nr_targets);
+       rc = cxl_switch_decoder_init(port, cxlsd, id, nr_targets);
        if (rc) {
                kfree(cxlsd);
                return ERR_PTR(rc);
@@ -2171,14 +2182,15 @@ EXPORT_SYMBOL_NS_GPL(cxl_switch_decoder_alloc, "CXL");
 /**
  * cxl_endpoint_decoder_alloc - Allocate an endpoint decoder
  * @port: owning port of this decoder
+ * @id: HDM decoder instance number within @port
  *
  * Return: A new cxl decoder to be registered by cxl_decoder_add()
  */
-struct cxl_endpoint_decoder *cxl_endpoint_decoder_alloc(struct cxl_port *port)
+struct cxl_endpoint_decoder *cxl_endpoint_decoder_alloc(struct cxl_port *port,
+                                                       int id)
 {
        struct cxl_endpoint_decoder *cxled;
        struct cxl_decoder *cxld;
-       int rc;
 
        if (!is_cxl_endpoint(port))
                return ERR_PTR(-EINVAL);
@@ -2190,11 +2202,7 @@ struct cxl_endpoint_decoder *cxl_endpoint_decoder_alloc(struct cxl_port *port)
        cxled->pos = -1;
        cxled->part = -1;
        cxld = &cxled->cxld;
-       rc = cxl_decoder_init(port, cxld);
-       if (rc)  {
-               kfree(cxled);
-               return ERR_PTR(rc);
-       }
+       cxl_decoder_init(port, cxld, id);
 
        cxld->dev.type = &cxl_decoder_endpoint_type;
        return cxled;
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index baa6df2d362a..c8e151be071e 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -571,7 +571,7 @@ struct cxl_dax_region {
  * @endpoints: cxl_ep instances, endpoints that are a descendant of this port
  * @regions: cxl_region_ref instances, regions mapped by this port
  * @parent_dport: dport that points to this port in the parent
- * @decoder_ida: allocator for decoder ids
+ * @decoder_ida: allocator for root decoder ids
  * @reg_map: component and ras register mapping parameters
  * @regs: mapped component registers
  * @nr_dports: number of entries in @dports
@@ -807,9 +807,11 @@ bool is_endpoint_decoder(struct device *dev);
 struct cxl_root_decoder *cxl_root_decoder_alloc(struct cxl_port *port,
                                                unsigned int nr_targets);
 struct cxl_switch_decoder *cxl_switch_decoder_alloc(struct cxl_port *port,
+                                                   int id,
                                                    unsigned int nr_targets);
 int cxl_decoder_add(struct cxl_decoder *cxld);
-struct cxl_endpoint_decoder *cxl_endpoint_decoder_alloc(struct cxl_port *port);
+struct cxl_endpoint_decoder *cxl_endpoint_decoder_alloc(struct cxl_port *port,
+                                                       int id);
 int cxl_decoder_add_locked(struct cxl_decoder *cxld);
 int cxl_decoder_autoremove(struct device *host, struct cxl_decoder *cxld);
 static inline int cxl_root_decoder_autoremove(struct device *host,
diff --git a/tools/testing/cxl/test/cxl.c b/tools/testing/cxl/test/cxl.c
index e3bed17ae253..8b6e41e85ca0 100644
--- a/tools/testing/cxl/test/cxl.c
+++ b/tools/testing/cxl/test/cxl.c
@@ -1476,7 +1476,7 @@ static int mock_cxl_enumerate_decoders(struct cxl_hdm *cxlhdm,
                if (target_count) {
                        struct cxl_switch_decoder *cxlsd;
 
-                       cxlsd = cxl_switch_decoder_alloc(port, target_count);
+                       cxlsd = cxl_switch_decoder_alloc(port, i, target_count);
                        if (IS_ERR(cxlsd)) {
                                dev_warn(&port->dev,
                                         "Failed to allocate the decoder\n");
@@ -1486,7 +1486,7 @@ static int mock_cxl_enumerate_decoders(struct cxl_hdm *cxlhdm,
                } else {
                        struct cxl_endpoint_decoder *cxled;
 
-                       cxled = cxl_endpoint_decoder_alloc(port);
+                       cxled = cxl_endpoint_decoder_alloc(port, i);
 
                        if (IS_ERR(cxled)) {
                                dev_warn(&port->dev,


> ---
>  drivers/cxl/acpi.c           |  26 +++---
>  drivers/cxl/core/atl.c       |   4 +-
>  drivers/cxl/core/hdm.c       | 118 +++++++++++++-------------
>  drivers/cxl/core/pci.c       |   8 +-
>  drivers/cxl/core/port.c      |  36 ++++----
>  drivers/cxl/core/region.c    | 102 +++++++++++-----------
>  drivers/cxl/cxl.h            |   2 +-
>  drivers/cxl/pci.c            |   2 +-
>  drivers/cxl/port.c           |   4 +-
>  include/cxl/cxl.h            |  29 +++++--
>  tools/testing/cxl/test/cxl.c | 158 +++++++++++++++++------------------
>  11 files changed, 248 insertions(+), 241 deletions(-)
>
