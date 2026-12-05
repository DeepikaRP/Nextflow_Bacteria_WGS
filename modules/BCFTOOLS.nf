process BCFTOOLS { 
	publishDir 'results/vcf', mode: 'copy'
	input:
	tuple val(sample_id), path(bam_sorted)
	path(reference)
	
	output:
	tuple val(sample_id), path("${sample_id}.vcf"), emit: vcf
	tuple val(sample_id), path("${sample_id}_snps.vcf"), emit: snps_vcf
	
	script:
	"""
	set -euo pipefail
	bcftools mpileup -f ${reference} ${bam_sorted} | bcftools call -mv -Ov -o ${sample_id}.vcf
	bcftools view -v snps ${sample_id}.vcf -Ov -o ${sample_id}_snps.vcf
	"""
}
