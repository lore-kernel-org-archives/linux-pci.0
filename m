Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862349;
	b=eLCiTgs2sDiRpjRE93U8uZvI80nLNCuRFO70kAN1TgiS17pir0VEbiIhMsc/LDTSJ/Oj
	 9OGDovMbMqFLOl7Vn6U6tbHqBjvzb6R7xulayjZvHBEgbIFj8XALENEP0xkrq7iZR1syR
	 uGd/rZLh3r2ikfdkvb90QVAU0rASOl7HsAyLikn7Qg7k/Bfbwahq33XT+Ua5IiE+R30wq
	 FH5UTfysuv4nQb+4H0RJ4Quv5bUODXJt1X/XJIu3VyiM9rQds/aKz6v3QxQC+V9dVotnY
	 a1WXNyc7woxuZvS2OUnM0+f5Q4ecQpUYhRgZAdUoBmxfIuY6so21OGBTNsYSF4rtlQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862349;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1jOw8CBZG0Xn310hxP6mNNZRzqRdhhBsuwqSOPCZ/Xc=;
	b=AOk8qCBnTQ5Fcgbl2lKi19dJrcd6pFcH1ahXFRhm42YAMvJgE88gdKLe7GC7eMqEYny8
	 lhp6rR5iDmHwjGwPmFuC5oBh0O6FYLZeGK0go4zy4h4e+S/KeG0123VeBdLUJXFkcCfX8
	 Au9PDf+QywcPQduEZoiGNWTDnCFaO0cRtlOBmRnvGwLu2OCQzAj+Rb7FMc1WrftDaJi+o
	 9wOQexyNUG+V5L5Or56SnKJDPUr+kx5CnMqp0FJ0ifDeXWjj42TQPFLLxM3O+mZB6En56
	 OBW0qb0OqvBoKgpwNEUlbzu4fJbj/DHV/PD0YdJbRCO3tT0oBbyVZY7hC1YkC6IpKjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Smt+3Fmc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00629606A31A;
	Thu, 10 Dec 2026 00:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Smt+3Fmc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8082B1F0092B;
	Thu, 10 Dec 2026 00:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862348;
	bh=1jOw8CBZG0Xn310hxP6mNNZRzqRdhhBsuwqSOPCZ/Xc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Smt+3FmcYIZDavjW1kcIS9rvGZiMkwKFElwfw2aPkiDsA287FYEKaftx1yd9bbJJ3
	 yvx4x6JFE+1oQd9zBRibpq8yPXgo0RGYo3osQAiT6ZLcmRb2B9TsyMhos1L//BOdtl
	 3pM6IFMlt93MekG8Pb4lUYKqkueACmjAbs26C1Ex9phhpUAUX13rjZCI+928P+b8kc
	 SLF44i1ufaYpswlxBmo5pwCZEhkbu4BHwrJC9bXcuay2YcoeAdxPoBHHw+FD3ARl2y
	 iqqOB4ak6NkGBNhvjGFzXDvSGot3oiQTBAU6O/2Ts6AHzJ7qLTQkrFMb+1Xqi6z+tI
	 SK7t9FP2AcAlw==
Date: Thu, 10 Dec 2026 00:25:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ahmed Tiba <ahmed.tiba@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck
 <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, Hanjun Guo
 <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai
 Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, Saket Dumbre
 <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang
 <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Mahesh J
 Salgaonkar <mahesh@linux.ibm.com>, Oliver O'Halloran <oohall@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
 linux-cxl@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-edac@vger.kernel.org, linux-doc@vger.kernel.org,
 pawel.chmielewski@intel.com, rdunlap@infradead.org, justin.he@arm.com,
 David.Hu2@arm.com, Michael.Zhao2@arm.com, icheng@nvidia.com,
 Dmitry.Lamerov@arm.com, maciej.wieczor-retman@intel.com,
 sourabhjain@linux.ibm.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/22] ACPI: APEI: GHES: track error status pool
 allocation size
Message-ID: <20261210002537.63ff5fb3@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-3-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-3-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:08 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_in_nmi_queue_one_entry() allocates a queue node using the error
> status length read from the initial header. The subsequent full read
> accepts a shorter error status, but ghes_proc_in_irq() recalculates the
> size to free from that shorter record. This leaves part of the original
> allocation in ghes_estatus_pool permanently allocated.

Why would that error status length change? 

The Sashiko talks about malicious firmware changing it.
If we actually care about that (I don't think we do as guarding this
stuff against firmware that is messing with us is a hard job)
then defend it where we take a snap shot.  So in
ghes_in_nmi_queue_one_entry() check the length hasn't changed between
the header read and the full read.  If it has "scream" and fail as someone
is attacking us.  So basically same as the too long question which
will fail (I think) in cper_estatus_check_header().

So as far as I'm concerned,
1. Not a fix.
2. Maybe not hardening that we want to do.
3. If we do, then harden at source for malicious firmware, then we don't
   to worry about the size changing anywhere else.

Jonathan

> 
> Store the allocation size in the queue node and use it whenever the node
> is returned to the pool.
> 
> Fixes: d9f608dc1564 ("ACPI / APEI: Only use queued estatus entry during in_nmi_queue_one_entry()")
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708141940.75EA51F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  drivers/acpi/apei/ghes.c | 8 +++-----
>  include/acpi/ghes.h      | 1 +
>  2 files changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 18dc77491277..03eee0b2500e 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -1348,7 +1348,6 @@ static void ghes_proc_in_irq(struct irq_work *irq_work)
>  	struct ghes_estatus_node *estatus_node;
>  	struct acpi_hest_generic *generic;
>  	struct acpi_hest_generic_status *estatus;
> -	u32 len, node_len;
>  
>  	llnode = llist_del_all(&ghes_estatus_llist);
>  	/*
> @@ -1361,8 +1360,6 @@ static void ghes_proc_in_irq(struct irq_work *irq_work)
>  		estatus_node = llist_entry(llnode, struct ghes_estatus_node,
>  					   llnode);
>  		estatus = GHES_ESTATUS_FROM_NODE(estatus_node);
> -		len = cper_estatus_len(estatus);
> -		node_len = GHES_ESTATUS_NODE_LEN(len);
>  
>  		ghes_do_proc(estatus_node->ghes, estatus);
>  
> @@ -1372,7 +1369,7 @@ static void ghes_proc_in_irq(struct irq_work *irq_work)
>  				ghes_estatus_cache_add(generic, estatus);
>  		}
>  		gen_pool_free(ghes_estatus_pool, (unsigned long)estatus_node,
> -			      node_len);
> +			      estatus_node->node_len);
>  
>  		llnode = next;
>  	}
> @@ -1431,6 +1428,7 @@ static int ghes_in_nmi_queue_one_entry(struct ghes *ghes,
>  	if (!estatus_node)
>  		return -ENOMEM;
>  
> +	estatus_node->node_len = node_len;
>  	estatus_node->ghes = ghes;
>  	estatus_node->generic = ghes->generic;
>  	estatus = GHES_ESTATUS_FROM_NODE(estatus_node);
> @@ -1467,7 +1465,7 @@ static int ghes_in_nmi_queue_one_entry(struct ghes *ghes,
>  
>  no_work:
>  	gen_pool_free(ghes_estatus_pool, (unsigned long)estatus_node,
> -		      node_len);
> +		      estatus_node->node_len);
>  
>  	return rc;
>  }
> diff --git a/include/acpi/ghes.h b/include/acpi/ghes.h
> index 7acf209061ea..56274dbe3bff 100644
> --- a/include/acpi/ghes.h
> +++ b/include/acpi/ghes.h
> @@ -37,6 +37,7 @@ struct ghes_estatus_node {
>  	struct llist_node llnode;
>  	struct acpi_hest_generic *generic;
>  	struct ghes *ghes;
> +	u32 node_len;
>  };
>  
>  struct ghes_estatus_cache {
> 

